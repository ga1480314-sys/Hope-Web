###### Class com.venter.hopweb.EditorManager (com.venter.hopweb.EditorManager)
.class public Lcom/venter/hopweb/EditorManager;
.super Ljava/lang/Object;
.source "EditorManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/EditorManager$FileItemCard;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field public static activity:Lcom/venter/hopweb/EditorActivity; = null

.field public static charsAdder:Lcom/venter/hopweb/w/CharsAdder; = null

.field public static charsAdderCup:Landroid/widget/LinearLayout; = null

.field public static editorCup:Landroid/widget/LinearLayout; = null

.field public static everywherePreviewFile:Ljava/io/File; = null

.field public static fileCardsList:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/venter/hopweb/EditorManager$FileItemCard;",
            ">;"
        }
    .end annotation
.end field

.field public static filesListHsv:Landroid/widget/HorizontalScrollView; = null

.field public static filesListLayout:Landroid/widget/LinearLayout; = null

.field public static findAndReplaceCup:Landroid/widget/LinearLayout; = null

.field public static isRunningDatabase:Ljava/lang/Boolean; = null

.field public static isRunningServer:Ljava/lang/Boolean; = null

.field public static isSaved:Z = true

.field public static nowEditingFile:Ljava/io/File;

.field public static nowEditor:Lcom/venter/hopweb/w/Editor;

.field public static nowFileItemCard:Lcom/venter/hopweb/EditorManager$FileItemCard;

.field public static optionsMenu:Landroid/view/Menu;

.field public static toolbar:Landroidx/appcompat/widget/Toolbar;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    .line 55
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lcom/venter/hopweb/EditorManager;->isRunningServer:Ljava/lang/Boolean;

    .line 56
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/EditorManager;->isRunningDatabase:Ljava/lang/Boolean;

    const/4 v0, 0x0

    .line 58
    sput-object v0, Lcom/venter/hopweb/EditorManager;->everywherePreviewFile:Ljava/io/File;

    .line 60
    sput-object v0, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addFile(Ljava/io/File;)Lcom/venter/hopweb/EditorManager$FileItemCard;
    .registers 6

    .line 608
    sget-object v0, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    if-nez v0, :cond_b

    .line 610
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    .line 612
    :cond_b
    sget-object v0, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/venter/hopweb/EditorManager$FileItemCard;

    .line 613
    iget-object v2, v1, Lcom/venter/hopweb/EditorManager$FileItemCard;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    return-object v1

    .line 619
    :cond_2e
    new-instance v0, Lcom/venter/hopweb/EditorManager$FileItemCard;

    sget-object v1, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {v0, v1, p0}, Lcom/venter/hopweb/EditorManager$FileItemCard;-><init>(Landroid/content/Context;Ljava/io/File;)V

    .line 620
    new-instance v1, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda19;-><init>(Ljava/io/File;)V

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/EditorManager$FileItemCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 623
    sget-object p0, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 624
    sget-object p0, Lcom/venter/hopweb/EditorManager;->filesListLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 625
    sget-object p0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result p0

    sget-object v2, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v2, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    sget-object v3, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    .line 626
    invoke-static {v3, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    sget-object v4, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v4, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    .line 625
    invoke-static {v0, p0, v2, v3, v1}, Lcom/venter/hopweb/u/Utils;->setMargin(Landroid/view/View;IIII)V

    return-object v0
.end method

.method public static chooseEverywherePreview()V
    .registers 3

    .line 304
    new-instance v0, Lcom/venter/filepicker/FilePicker;

    sget-object v1, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    iget-boolean v2, v1, Lcom/venter/hopweb/BaseActivity;->isNightMode:Z

    invoke-direct {v0, v1, v2}, Lcom/venter/filepicker/FilePicker;-><init>(Landroid/content/Context;Z)V

    .line 305
    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Lcom/venter/filepicker/FilePicker;->setHomeFolder(Ljava/io/File;)V

    const/4 v1, 0x0

    .line 306
    invoke-virtual {v0, v1}, Lcom/venter/filepicker/FilePicker;->setForPickingFolder(Z)V

    .line 307
    sget-object v1, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    const v2, 0x7f1000ac

    invoke-virtual {v1, v2}, Lcom/venter/hopweb/EditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/venter/filepicker/FilePicker;->setDialogTitle(Ljava/lang/String;)V

    .line 308
    new-instance v1, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda3;

    invoke-direct {v1}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v1}, Lcom/venter/filepicker/FilePicker;->setOnSelectedListener(Lcom/venter/filepicker/OnSelectedListener;)V

    .line 326
    invoke-virtual {v0}, Lcom/venter/filepicker/FilePicker;->show()V

    return-void
.end method

.method public static close()V
    .registers 3

    .line 450
    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    .line 452
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Editor;->destroyDrawingCache()V

    .line 453
    sput-object v1, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    .line 454
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 456
    :cond_d
    sget-object v0, Lcom/venter/hopweb/EditorManager;->toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/Toolbar;->setSubtitle(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 457
    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->setOptionsMenuVisibility(Z)V

    .line 458
    sget-object v1, Lcom/venter/hopweb/EditorManager;->charsAdderCup:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 459
    sget-object v1, Lcom/venter/hopweb/EditorManager;->findAndReplaceCup:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 460
    sget-object v1, Lcom/venter/hopweb/EditorManager;->editorCup:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 461
    sget-object v1, Lcom/venter/hopweb/EditorManager;->editorCup:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 462
    sget-object v1, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    iget-object v1, v1, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v1, v1, Lcom/venter/hopweb/databinding/EditorBinding;->noFileRelativeLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 463
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->destroy()V

    return-void
.end method

.method public static closeFile()Z
    .registers 1

    .line 379
    new-instance v0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda16;-><init>()V

    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->closeFile(Ljava/lang/Runnable;)Z

    move-result v0

    return v0
.end method

.method public static closeFile(Ljava/lang/Runnable;)Z
    .registers 6

    const/4 v0, 0x0

    .line 410
    invoke-static {v0}, Lcom/venter/hopweb/ExplorerManager;->hideExplorer(Z)V

    .line 412
    sget-object v1, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    const/4 v2, 0x1

    if-eqz v1, :cond_58

    .line 414
    sget-boolean v1, Lcom/venter/hopweb/EditorManager;->isSaved:Z

    if-nez v1, :cond_51

    .line 416
    new-instance v1, Lcom/venter/hopweb/w/Dl;

    sget-object v2, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {v1, v2}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 417
    iget-object v2, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v3, 0x7f1000bf

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 418
    iget-object v2, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v3, 0x7f1000be

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 419
    iget-object v2, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    new-instance v3, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda21;

    invoke-direct {v3, p0}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda21;-><init>(Ljava/lang/Runnable;)V

    const v4, 0x7f10023e

    invoke-virtual {v2, v4, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 425
    iget-object v2, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v3, 0x7f1000bd

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 426
    invoke-virtual {v1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    const/4 v2, -0x2

    .line 427
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    const/high16 v3, -0x10000

    .line 428
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 429
    new-instance v3, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda22;

    invoke-direct {v3, v1, p0}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda22;-><init>(Landroidx/appcompat/app/AlertDialog;Ljava/lang/Runnable;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return v0

    .line 439
    :cond_51
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->close()V

    .line 440
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return v2

    .line 444
    :cond_58
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return v2
.end method

.method public static controlOptionsMenu()V
    .registers 3

    .line 210
    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->getMode(Ljava/io/File;)Ltextwarrior/common/Language$Type;

    move-result-object v0

    .line 212
    sget-object v1, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    const v2, 0x7f08024a

    invoke-interface {v1, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    new-instance v2, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda5;

    invoke-direct {v2}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 216
    sget-object v1, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    const v2, 0x7f0801ab

    invoke-interface {v1, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    new-instance v2, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 221
    sget-object v1, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    const v2, 0x7f0801be

    invoke-interface {v1, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    new-instance v2, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda7;-><init>()V

    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 226
    sget-object v1, Ltextwarrior/common/Language$Type;->HTML:Ltextwarrior/common/Language$Type;

    const v2, 0x7f0800ed

    if-eq v0, v1, :cond_60

    sget-object v1, Ltextwarrior/common/Language$Type;->CSS:Ltextwarrior/common/Language$Type;

    if-eq v0, v1, :cond_60

    sget-object v1, Ltextwarrior/common/Language$Type;->JS:Ltextwarrior/common/Language$Type;

    if-eq v0, v1, :cond_60

    sget-object v1, Ltextwarrior/common/Language$Type;->JSON:Ltextwarrior/common/Language$Type;

    if-eq v0, v1, :cond_60

    sget-object v1, Ltextwarrior/common/Language$Type;->XML:Ltextwarrior/common/Language$Type;

    if-eq v0, v1, :cond_60

    sget-object v1, Ltextwarrior/common/Language$Type;->PHP:Ltextwarrior/common/Language$Type;

    if-ne v0, v1, :cond_55

    goto :goto_60

    .line 237
    :cond_55
    sget-object v0, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    invoke-interface {v0, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_6e

    .line 230
    :cond_60
    :goto_60
    sget-object v0, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    invoke-interface {v0, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    new-instance v1, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda8;-><init>()V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 240
    :goto_6e
    sget-object v0, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    const v1, 0x7f0801f3

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    new-instance v1, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda9;-><init>()V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 245
    sget-object v0, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    const v1, 0x7f0800df

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    new-instance v1, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda10;

    invoke-direct {v1}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda10;-><init>()V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 257
    sget-object v0, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    const v1, 0x7f0800e0

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    new-instance v1, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda12;

    invoke-direct {v1}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda12;-><init>()V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 264
    sget-object v0, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    const v1, 0x7f08007c

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    new-instance v1, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda13;

    invoke-direct {v1}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda13;-><init>()V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 269
    sget-object v0, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    const v1, 0x7f08007e

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    new-instance v1, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda14;

    invoke-direct {v1}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda14;-><init>()V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 288
    sget-object v0, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    const v1, 0x7f08007d

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    new-instance v1, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda15;

    invoke-direct {v1}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda15;-><init>()V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    return-void
.end method

.method private static destroy()V
    .registers 2

    const/4 v0, 0x0

    .line 467
    sput-object v0, Lcom/venter/hopweb/EditorManager;->nowFileItemCard:Lcom/venter/hopweb/EditorManager$FileItemCard;

    .line 468
    sput-object v0, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    const/4 v1, 0x1

    .line 469
    sput-boolean v1, Lcom/venter/hopweb/EditorManager;->isSaved:Z

    .line 470
    sput-object v0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    return-void
.end method

.method public static everywherePreview()V
    .registers 2

    .line 331
    sget-object v0, Lcom/venter/hopweb/EditorManager;->everywherePreviewFile:Ljava/io/File;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_18

    .line 338
    :cond_b
    :try_start_b
    sget-object v0, Lcom/venter/hopweb/EditorManager;->everywherePreviewFile:Ljava/io/File;

    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->previewForFile(Ljava/io/File;)V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_10} :catch_11

    goto :goto_1b

    :catch_11
    move-exception v0

    .line 340
    sget-object v1, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v1, v0}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    goto :goto_1b

    .line 333
    :cond_18
    :goto_18
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->chooseEverywherePreview()V

    :goto_1b
    return-void
.end method

.method public static getMode(Ljava/io/File;)Ltextwarrior/common/Language$Type;
    .registers 1

    .line 514
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/venter/hopweb/EditorManager;->getMode(Ljava/lang/String;)Ltextwarrior/common/Language$Type;

    move-result-object p0

    return-object p0
.end method

.method public static getMode(Ljava/lang/String;)Ltextwarrior/common/Language$Type;
    .registers 2

    .line 519
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const-string v0, ".html"

    .line 520
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 522
    sget-object p0, Ltextwarrior/common/Language$Type;->HTML:Ltextwarrior/common/Language$Type;

    return-object p0

    :cond_f
    const-string v0, ".js"

    .line 524
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 526
    sget-object p0, Ltextwarrior/common/Language$Type;->JS:Ltextwarrior/common/Language$Type;

    return-object p0

    :cond_1a
    const-string v0, ".css"

    .line 528
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    .line 530
    sget-object p0, Ltextwarrior/common/Language$Type;->CSS:Ltextwarrior/common/Language$Type;

    return-object p0

    :cond_25
    const-string v0, ".php"

    .line 532
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 534
    sget-object p0, Ltextwarrior/common/Language$Type;->PHP:Ltextwarrior/common/Language$Type;

    return-object p0

    :cond_30
    const-string v0, ".xml"

    .line 536
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 538
    sget-object p0, Ltextwarrior/common/Language$Type;->XML:Ltextwarrior/common/Language$Type;

    return-object p0

    :cond_3b
    const-string v0, ".json"

    .line 540
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_46

    .line 542
    sget-object p0, Ltextwarrior/common/Language$Type;->JSON:Ltextwarrior/common/Language$Type;

    return-object p0

    .line 546
    :cond_46
    sget-object p0, Ltextwarrior/common/Language$Type;->TEXT:Ltextwarrior/common/Language$Type;

    return-object p0
.end method

.method public static init(Lcom/venter/hopweb/EditorActivity;Landroid/widget/LinearLayout;Landroidx/appcompat/widget/Toolbar;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/HorizontalScrollView;Landroid/widget/LinearLayout;)V
    .registers 7

    .line 66
    sput-object p0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    .line 67
    sput-object p1, Lcom/venter/hopweb/EditorManager;->editorCup:Landroid/widget/LinearLayout;

    .line 68
    sput-object p2, Lcom/venter/hopweb/EditorManager;->toolbar:Landroidx/appcompat/widget/Toolbar;

    .line 69
    sput-object p3, Lcom/venter/hopweb/EditorManager;->charsAdderCup:Landroid/widget/LinearLayout;

    .line 70
    sput-object p6, Lcom/venter/hopweb/EditorManager;->findAndReplaceCup:Landroid/widget/LinearLayout;

    .line 71
    sput-object p4, Lcom/venter/hopweb/EditorManager;->filesListLayout:Landroid/widget/LinearLayout;

    .line 72
    sput-object p5, Lcom/venter/hopweb/EditorManager;->filesListHsv:Landroid/widget/HorizontalScrollView;

    const/4 p0, 0x0

    .line 73
    sput-object p0, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    const/4 p1, 0x1

    .line 74
    sput-boolean p1, Lcom/venter/hopweb/EditorManager;->isSaved:Z

    .line 75
    sput-object p0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    const/4 p1, 0x0

    .line 76
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    sput-object p1, Lcom/venter/hopweb/EditorManager;->isRunningServer:Ljava/lang/Boolean;

    .line 77
    sput-object p1, Lcom/venter/hopweb/EditorManager;->isRunningDatabase:Ljava/lang/Boolean;

    .line 78
    sput-object p0, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    .line 79
    sput-object p0, Lcom/venter/hopweb/EditorManager;->nowFileItemCard:Lcom/venter/hopweb/EditorManager$FileItemCard;

    return-void
.end method

.method static synthetic lambda$addFile$25(Ljava/io/File;Landroid/view/View;)V
    .registers 2

    .line 621
    invoke-static {p0}, Lcom/venter/hopweb/EditorManager;->setFile(Ljava/io/File;)V

    return-void
.end method

.method static synthetic lambda$chooseEverywherePreview$19(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 5

    .line 309
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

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

    if-nez v0, :cond_2c

    .line 311
    sget-object p0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    const p1, 0x7f1001f0

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/BaseActivity;->toast(I)V

    goto :goto_4f

    .line 315
    :cond_2c
    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->getMode(Ljava/io/File;)Ltextwarrior/common/Language$Type;

    move-result-object v0

    sget-object v1, Ltextwarrior/common/Language$Type;->HTML:Ltextwarrior/common/Language$Type;

    if-eq v0, v1, :cond_4a

    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isArm64:Z

    if-eqz v0, :cond_41

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->getMode(Ljava/io/File;)Ltextwarrior/common/Language$Type;

    move-result-object v0

    sget-object v1, Ltextwarrior/common/Language$Type;->PHP:Ltextwarrior/common/Language$Type;

    if-ne v0, v1, :cond_41

    goto :goto_4a

    .line 322
    :cond_41
    sget-object p0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    const p1, 0x7f100260

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/BaseActivity;->toast(I)V

    goto :goto_4f

    .line 317
    :cond_4a
    :goto_4a
    sput-object p1, Lcom/venter/hopweb/EditorManager;->everywherePreviewFile:Ljava/io/File;

    .line 318
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    :goto_4f
    return-void
.end method

.method static synthetic lambda$closeFile$21()V
    .registers 5

    const/4 v0, 0x0

    .line 380
    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->setOptionsMenuVisibility(Z)V

    const/4 v1, 0x0

    .line 381
    sput-object v1, Lcom/venter/hopweb/EditorManager;->charsAdder:Lcom/venter/hopweb/w/CharsAdder;

    .line 383
    sget-object v2, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    if-eqz v2, :cond_42

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_13

    goto :goto_42

    .line 393
    :cond_13
    sget-object v2, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_19
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/venter/hopweb/EditorManager$FileItemCard;

    .line 395
    iget-boolean v4, v3, Lcom/venter/hopweb/EditorManager$FileItemCard;->isSelected:Z

    if-eqz v4, :cond_19

    .line 398
    sget-object v1, Lcom/venter/hopweb/EditorManager;->filesListLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    move-object v1, v3

    .line 403
    :cond_2f
    sget-object v2, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 405
    sget-object v1, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/venter/hopweb/EditorManager$FileItemCard;

    iget-object v0, v0, Lcom/venter/hopweb/EditorManager$FileItemCard;->file:Ljava/io/File;

    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->setFile(Ljava/io/File;)V

    return-void

    .line 385
    :cond_42
    :goto_42
    sget-object v2, Lcom/venter/hopweb/EditorManager;->filesListLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 386
    sput-object v1, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    .line 387
    invoke-static {v0}, Lcom/venter/hopweb/ExplorerManager;->showExplorer(Z)V

    return-void
.end method

.method static synthetic lambda$closeFile$22(Ljava/lang/Runnable;)V
    .registers 1

    .line 421
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->close()V

    .line 422
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$closeFile$23(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 420
    new-instance p1, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda17;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda17;-><init>(Ljava/lang/Runnable;)V

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->save(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$closeFile$24(Landroidx/appcompat/app/AlertDialog;Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 3

    .line 430
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->unstar()V

    .line 431
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 432
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->close()V

    .line 433
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$controlOptionsMenu$10(Landroid/view/MenuItem;)Z
    .registers 1

    .line 222
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->save()V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$controlOptionsMenu$11(Landroid/view/MenuItem;)Z
    .registers 1

    .line 231
    sget-object p0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/Editor;->format()V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$controlOptionsMenu$12(Landroid/view/MenuItem;)Z
    .registers 1

    .line 241
    sget-object p0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/Editor;->jumpToLine()V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$controlOptionsMenu$13(Landroid/view/MenuItem;)Z
    .registers 2

    .line 246
    sget-object p0, Lcom/venter/hopweb/EditorManager;->findAndReplaceCup:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p0

    if-nez p0, :cond_10

    .line 248
    sget-object p0, Lcom/venter/hopweb/EditorManager;->findAndReplaceCup:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_16

    .line 252
    :cond_10
    sget-object p0, Lcom/venter/hopweb/EditorManager;->findAndReplaceCup:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_16
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$controlOptionsMenu$14(Landroid/view/MenuItem;)Z
    .registers 3

    .line 258
    new-instance p0, Landroid/content/Intent;

    sget-object v0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    const-class v1, Lcom/venter/hopweb/PreviewActivity;

    invoke-direct {p0, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "url"

    const-string v1, "https://developer.mozilla.org/"

    .line 259
    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 260
    sget-object v0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-virtual {v0, p0}, Lcom/venter/hopweb/EditorActivity;->startActivity(Landroid/content/Intent;)V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$controlOptionsMenu$15(Landroid/view/MenuItem;)Z
    .registers 1

    .line 265
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->closeFile()Z

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$controlOptionsMenu$16(Landroid/view/MenuItem;)Z
    .registers 4

    .line 271
    sget-object p0, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/venter/hopweb/EditorManager$FileItemCard;

    .line 273
    iget-boolean v2, v0, Lcom/venter/hopweb/EditorManager$FileItemCard;->isSelected:Z

    if-eqz v2, :cond_6

    goto :goto_19

    :cond_18
    move-object v0, v1

    .line 280
    :goto_19
    sget-object p0, Lcom/venter/hopweb/EditorManager;->filesListLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 282
    sput-object v1, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    .line 283
    iget-object p0, v0, Lcom/venter/hopweb/EditorManager$FileItemCard;->file:Ljava/io/File;

    invoke-static {p0}, Lcom/venter/hopweb/EditorManager;->addFile(Ljava/io/File;)Lcom/venter/hopweb/EditorManager$FileItemCard;

    .line 284
    iget-object p0, v0, Lcom/venter/hopweb/EditorManager$FileItemCard;->file:Ljava/io/File;

    invoke-static {p0}, Lcom/venter/hopweb/EditorManager;->setFileItemCardSelected(Ljava/io/File;)V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$controlOptionsMenu$17()V
    .registers 3

    const/4 v0, 0x0

    .line 290
    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->setOptionsMenuVisibility(Z)V

    const/4 v1, 0x0

    .line 291
    sput-object v1, Lcom/venter/hopweb/EditorManager;->charsAdder:Lcom/venter/hopweb/w/CharsAdder;

    .line 293
    sget-object v2, Lcom/venter/hopweb/EditorManager;->filesListLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 294
    sput-object v1, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    .line 296
    invoke-static {v0}, Lcom/venter/hopweb/ExplorerManager;->showExplorer(Z)V

    return-void
.end method

.method static synthetic lambda$controlOptionsMenu$18(Landroid/view/MenuItem;)Z
    .registers 1

    .line 289
    new-instance p0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda20;

    invoke-direct {p0}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda20;-><init>()V

    invoke-static {p0}, Lcom/venter/hopweb/EditorManager;->closeFile(Ljava/lang/Runnable;)Z

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$controlOptionsMenu$8(Landroid/view/MenuItem;)Z
    .registers 1

    .line 213
    sget-object p0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/Editor;->undo()V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$controlOptionsMenu$9(Landroid/view/MenuItem;)Z
    .registers 1

    .line 217
    sget-object p0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/Editor;->redo()V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$save$20()V
    .registers 0

    return-void
.end method

.method static synthetic lambda$setFile$0()V
    .registers 0

    return-void
.end method

.method static synthetic lambda$setFile$1()V
    .registers 0

    .line 103
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->star()V

    return-void
.end method

.method static synthetic lambda$setFile$2(Landroid/view/View;)V
    .registers 2

    .line 120
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->save()V

    .line 121
    sget-object p0, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-static {p0}, Lcom/venter/hopweb/EditorManager;->previewHTML(Ljava/io/File;)V

    const-string p0, "preview_button_text"

    .line 122
    sget-object v0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p0, v0}, Lcom/venter/hopweb/u/TipsManager;->create(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$setFile$3(Landroid/view/View;)V
    .registers 2

    .line 128
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->save()V

    .line 129
    sget-object p0, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-static {p0}, Lcom/venter/hopweb/EditorManager;->previewPHP(Ljava/io/File;)V

    const-string p0, "preview_button_text"

    .line 130
    sget-object v0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p0, v0}, Lcom/venter/hopweb/u/TipsManager;->create(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$setFile$4(Landroid/content/DialogInterface;I)V
    .registers 2

    .line 145
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->everywherePreview()V

    const-string p0, "everywhere_preview"

    .line 146
    sget-object p1, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p0, p1}, Lcom/venter/hopweb/u/TipsManager;->create(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$setFile$5(Landroid/view/View;)V
    .registers 4

    .line 136
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->save()V

    const-string p0, "everywhere_preview"

    .line 138
    sget-object v0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p0, v0}, Lcom/venter/hopweb/u/TipsManager;->has(Ljava/lang/String;Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_38

    .line 140
    new-instance p0, Lcom/venter/hopweb/w/Dl;

    sget-object v0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {p0, v0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 141
    iget-object v0, p0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f100109

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f10010a

    .line 142
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 143
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda4;-><init>()V

    const v2, 0x7f10012e

    .line 144
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 148
    invoke-virtual {p0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_3b

    .line 152
    :cond_38
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->everywherePreview()V

    :goto_3b
    const-string p0, "preview_button_text"

    .line 155
    sget-object v0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p0, v0}, Lcom/venter/hopweb/u/TipsManager;->create(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$setFile$6(Landroid/view/View;)Z
    .registers 1

    .line 159
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->chooseEverywherePreview()V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$setFile$7(Ljava/io/File;Ljava/lang/Runnable;)V
    .registers 9

    .line 96
    :try_start_0
    sget-object v0, Lcom/venter/hopweb/EditorManager;->toolbar:Landroidx/appcompat/widget/Toolbar;

    const-string v1, "1:1"

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/Toolbar;->setSubtitle(Ljava/lang/CharSequence;)V

    .line 98
    invoke-static {p0}, Lcom/venter/hopweb/EditorManager;->addFile(Ljava/io/File;)Lcom/venter/hopweb/EditorManager$FileItemCard;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/EditorManager;->nowFileItemCard:Lcom/venter/hopweb/EditorManager$FileItemCard;

    .line 102
    sput-object p0, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    .line 103
    new-instance v0, Lcom/venter/hopweb/w/Editor;

    invoke-static {p0}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0}, Lcom/venter/hopweb/EditorManager;->getMode(Ljava/io/File;)Ltextwarrior/common/Language$Type;

    move-result-object v3

    sget-object v4, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    iget-boolean v5, v4, Lcom/venter/hopweb/EditorActivity;->isNightMode:Z

    new-instance v6, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda23;

    invoke-direct {v6}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda23;-><init>()V

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/venter/hopweb/w/Editor;-><init>(Ljava/lang/String;Ltextwarrior/common/Language$Type;Landroid/content/Context;ZLtextwarrior/onTextChangeEvent;)V

    sput-object v0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    .line 104
    sget-object v1, Lcom/venter/hopweb/EditorManager;->editorCup:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 105
    sget-object v0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    iget-object v0, v0, Lcom/venter/hopweb/EditorActivity;->binding:Lcom/venter/hopweb/databinding/EditorBinding;

    iget-object v0, v0, Lcom/venter/hopweb/databinding/EditorBinding;->noFileRelativeLayout:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 106
    sget-object v0, Lcom/venter/hopweb/EditorManager;->editorCup:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v0, 0x1

    .line 108
    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->setOptionsMenuVisibility(Z)V

    .line 109
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->controlOptionsMenu()V

    .line 110
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->unstar()V

    .line 112
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->reSetCharsAdder()V

    .line 113
    sget-object v0, Lcom/venter/hopweb/EditorManager;->charsAdderCup:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 115
    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->getMode(Ljava/io/File;)Ltextwarrior/common/Language$Type;

    move-result-object v0

    .line 117
    sget-object v1, Ltextwarrior/common/Language$Type;->HTML:Ltextwarrior/common/Language$Type;

    if-ne v0, v1, :cond_63

    .line 119
    new-instance v0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda24;

    invoke-direct {v0}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda24;-><init>()V

    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->setPreviewOnClick(Landroid/view/View$OnClickListener;)V

    goto :goto_80

    .line 125
    :cond_63
    sget-object v1, Ltextwarrior/common/Language$Type;->PHP:Ltextwarrior/common/Language$Type;

    if-ne v0, v1, :cond_70

    .line 127
    new-instance v0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda25;

    invoke-direct {v0}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda25;-><init>()V

    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->setPreviewOnClick(Landroid/view/View$OnClickListener;)V

    goto :goto_80

    .line 135
    :cond_70
    new-instance v0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->setPreviewOnClick(Landroid/view/View$OnClickListener;)V

    .line 158
    new-instance v0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->setPreviewOnLongClick(Landroid/view/View$OnLongClickListener;)V

    .line 164
    :goto_80
    invoke-static {p0}, Lcom/venter/hopweb/EditorManager;->setFileItemCardSelected(Ljava/io/File;)V

    .line 166
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_86
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_86} :catch_87

    goto :goto_8d

    :catch_87
    move-exception p0

    .line 170
    sget-object p1, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_8d
    return-void
.end method

.method public static preview()V
    .registers 1

    .line 552
    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {v0}, Lcom/venter/hopweb/w/Editor;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->preview(Ljava/lang/String;)V

    return-void
.end method

.method public static preview(Ljava/lang/String;)V
    .registers 2

    const/4 v0, 0x0

    .line 556
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/venter/hopweb/EditorManager;->preview(Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static preview(Ljava/lang/String;Ljava/lang/Boolean;)V
    .registers 3

    .line 560
    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/venter/hopweb/EditorManager;->preview(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    return-void
.end method

.method public static preview(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V
    .registers 6

    .line 564
    new-instance v0, Landroid/content/Intent;

    sget-object v1, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    const-class v2, Lcom/venter/hopweb/PreviewActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "html"

    .line 565
    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p0, "baseUrl"

    .line 566
    invoke-virtual {v0, p0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p0, "isPHPOffline"

    .line 567
    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 568
    sget-object p0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static previewForFile(Ljava/io/File;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 572
    new-instance v0, Landroid/content/Intent;

    sget-object v1, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    const-class v2, Lcom/venter/hopweb/PreviewActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 573
    sget-object v1, Lcom/venter/hopweb/EditorManager;->isRunningServer:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "baseUrl"

    const-string v3, "html"

    const/4 v4, 0x1

    const-string v5, "isLoadFromCode"

    if-eqz v1, :cond_a3

    .line 575
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "http://"

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/venter/hopweb/u/Utils;->getIpAddressString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, ":"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v8, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget v8, v8, Lcom/venter/hopweb/u/Settings;->phpPort:I

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 576
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    const-string v10, ""

    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v8, "url"

    .line 575
    invoke-virtual {v0, v8, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 577
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v8, ".html"

    invoke-virtual {v1, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c7

    .line 579
    invoke-virtual {v0, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 580
    invoke-static {p0}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 581
    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 582
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/venter/hopweb/u/Utils;->getIpAddressString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget v3, v3, Lcom/venter/hopweb/u/Settings;->phpPort:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 583
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    sget-object v3, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v10}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/venter/hopweb/u/Utils;->encodeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 582
    invoke-virtual {v0, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_c7

    .line 588
    :cond_a3
    invoke-virtual {v0, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 589
    invoke-static {p0}, Lcom/venter/hopweb/u/Utils;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 590
    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 591
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "file://"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/venter/hopweb/u/Utils;->encodeUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 593
    :cond_c7
    :goto_c7
    sget-object p0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static previewHTML(Ljava/io/File;)V
    .registers 2

    .line 178
    :try_start_0
    invoke-static {p0}, Lcom/venter/hopweb/EditorManager;->previewForFile(Ljava/io/File;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_a

    :catch_4
    move-exception p0

    .line 180
    sget-object v0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0, p0}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_a
    return-void
.end method

.method public static previewPHP(Ljava/io/File;)V
    .registers 3

    .line 186
    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isArm64:Z

    if-nez v0, :cond_d

    .line 188
    sget-object p0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    const v0, 0x7f100260

    invoke-static {p0, v0}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    goto :goto_34

    .line 192
    :cond_d
    sget-object v0, Lcom/venter/hopweb/EditorManager;->isRunningServer:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 195
    :try_start_15
    invoke-static {p0}, Lcom/venter/hopweb/EditorManager;->previewForFile(Ljava/io/File;)V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_18} :catch_19

    goto :goto_34

    :catch_19
    move-exception p0

    .line 197
    sget-object v0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0, p0}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    goto :goto_34

    .line 202
    :cond_20
    sget-object v0, Lcom/venter/hopweb/u/server/php/PHPServerHelper;->Companion:Lcom/venter/hopweb/u/server/php/PHPServerHelper$Companion;

    sget-object v1, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-virtual {v0, v1, p0}, Lcom/venter/hopweb/u/server/php/PHPServerHelper$Companion;->runOffline(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 203
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p0

    .line 202
    invoke-static {v0, v1, p0}, Lcom/venter/hopweb/EditorManager;->preview(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;)V

    :goto_34
    return-void
.end method

.method public static reSetCharsAdder()V
    .registers 2

    .line 476
    sget-object v0, Lcom/venter/hopweb/EditorManager;->charsAdderCup:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 477
    new-instance v0, Lcom/venter/hopweb/w/CharsAdder;

    sget-object v1, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-direct {v0, v1}, Lcom/venter/hopweb/w/CharsAdder;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/venter/hopweb/EditorManager;->charsAdder:Lcom/venter/hopweb/w/CharsAdder;

    .line 478
    sget-object v1, Lcom/venter/hopweb/EditorManager;->charsAdderCup:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method public static save()V
    .registers 1

    .line 347
    new-instance v0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda11;-><init>()V

    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->save(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static save(Ljava/lang/Runnable;)V
    .registers 3

    .line 365
    :try_start_0
    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {v0}, Lcom/venter/hopweb/w/Editor;->getString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/venter/hopweb/u/Utils;->write(Ljava/lang/String;Ljava/io/File;)V

    .line 366
    invoke-static {}, Lcom/venter/hopweb/EditorManager;->unstar()V

    .line 367
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    .line 368
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_14} :catch_15

    goto :goto_1e

    :catch_15
    move-exception p0

    .line 372
    invoke-static {}, Lcom/venter/hopweb/u/Utils;->finishWaiting()V

    .line 373
    sget-object v0, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    invoke-static {v0, p0}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_1e
    return-void
.end method

.method public static setFile(Ljava/io/File;)V
    .registers 2

    .line 83
    new-instance v0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lcom/venter/hopweb/EditorManager;->setFile(Ljava/io/File;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setFile(Ljava/io/File;Ljava/lang/Runnable;)V
    .registers 4

    .line 86
    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    if-eqz v0, :cond_1c

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 p1, 0x0

    .line 88
    invoke-static {p1}, Lcom/venter/hopweb/ExplorerManager;->hideExplorer(Z)V

    .line 89
    invoke-static {p0}, Lcom/venter/hopweb/EditorManager;->setFileItemCardSelected(Ljava/io/File;)V

    return-void

    .line 93
    :cond_1c
    new-instance v0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0, p1}, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda18;-><init>(Ljava/io/File;Ljava/lang/Runnable;)V

    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->closeFile(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static setFileItemCardSelected(Ljava/io/File;)V
    .registers 8

    .line 634
    sget-object v0, Lcom/venter/hopweb/EditorManager;->fileCardsList:Ljava/util/List;

    if-nez v0, :cond_5

    return-void

    .line 635
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :cond_c
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_41

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/venter/hopweb/EditorManager$FileItemCard;

    .line 637
    iget-object v5, v4, Lcom/venter/hopweb/EditorManager$FileItemCard;->file:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2d

    .line 639
    invoke-virtual {v4}, Lcom/venter/hopweb/EditorManager$FileItemCard;->select()V

    const/4 v3, 0x1

    goto :goto_30

    .line 644
    :cond_2d
    invoke-virtual {v4}, Lcom/venter/hopweb/EditorManager$FileItemCard;->unselect()V

    :goto_30
    if-nez v3, :cond_c

    .line 649
    invoke-virtual {v4}, Lcom/venter/hopweb/EditorManager$FileItemCard;->getWidth()I

    move-result v4

    sget-object v5, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {v5, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    add-int/2addr v4, v5

    add-int/2addr v2, v4

    goto :goto_c

    .line 653
    :cond_41
    sget-object p0, Lcom/venter/hopweb/EditorManager;->filesListHsv:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p0, v2, v1}, Landroid/widget/HorizontalScrollView;->smoothScrollTo(II)V

    return-void
.end method

.method public static setOptionsMenuVisibility(Z)V
    .registers 3

    .line 598
    sget-object v0, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    if-eqz v0, :cond_19

    const/4 v0, 0x0

    .line 600
    :goto_5
    sget-object v1, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    invoke-interface {v1}, Landroid/view/Menu;->size()I

    move-result v1

    if-ge v0, v1, :cond_19

    .line 601
    sget-object v1, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    invoke-interface {v1, v0}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v1

    invoke-interface {v1, p0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_19
    return-void
.end method

.method public static setPreviewOnClick(Landroid/view/View$OnClickListener;)V
    .registers 2

    .line 353
    sget-object v0, Lcom/venter/hopweb/EditorManager;->charsAdder:Lcom/venter/hopweb/w/CharsAdder;

    iget-object v0, v0, Lcom/venter/hopweb/w/CharsAdder;->previewLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static setPreviewOnLongClick(Landroid/view/View$OnLongClickListener;)V
    .registers 2

    .line 358
    sget-object v0, Lcom/venter/hopweb/EditorManager;->charsAdder:Lcom/venter/hopweb/w/CharsAdder;

    iget-object v0, v0, Lcom/venter/hopweb/w/CharsAdder;->previewLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public static star()V
    .registers 4

    .line 483
    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    if-eqz v0, :cond_4b

    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowFileItemCard:Lcom/venter/hopweb/EditorManager$FileItemCard;

    if-eqz v0, :cond_4b

    .line 485
    iget-object v0, v0, Lcom/venter/hopweb/EditorManager$FileItemCard;->textView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "*"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 486
    sput-boolean v0, Lcom/venter/hopweb/EditorManager;->isSaved:Z

    .line 488
    sget-object v0, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    const v1, 0x7f0801be

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 489
    invoke-interface {v0}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 491
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 492
    sget-object v2, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    const v3, 0x7f05001c

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    const/4 v1, 0x1

    .line 493
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    :cond_4b
    return-void
.end method

.method public static unstar()V
    .registers 4

    .line 499
    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    if-eqz v0, :cond_38

    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowFileItemCard:Lcom/venter/hopweb/EditorManager$FileItemCard;

    if-eqz v0, :cond_38

    .line 501
    iget-object v0, v0, Lcom/venter/hopweb/EditorManager$FileItemCard;->textView:Landroid/widget/TextView;

    sget-object v1, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    .line 502
    sput-boolean v0, Lcom/venter/hopweb/EditorManager;->isSaved:Z

    .line 503
    sget-object v0, Lcom/venter/hopweb/EditorManager;->optionsMenu:Landroid/view/Menu;

    const v1, 0x7f0801be

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 504
    invoke-interface {v0}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 506
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 507
    sget-object v2, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    const v3, 0x7f05001f

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    const/4 v1, 0x0

    .line 508
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    :cond_38
    return-void
.end method

###### Class com.venter.hopweb.EditorManager.FileItemCard (com.venter.hopweb.EditorManager$FileItemCard)
.class public Lcom/venter/hopweb/EditorManager$FileItemCard;
.super Lcom/google/android/material/card/MaterialCardView;
.source "EditorManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/EditorManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileItemCard"
.end annotation


# instance fields
.field public file:Ljava/io/File;

.field icon:Landroid/graphics/drawable/Drawable;

.field imageView:Landroid/widget/ImageView;

.field public isSelected:Z

.field public textView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/io/File;)V
    .registers 11

    .line 664
    invoke-direct {p0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 659
    iput-boolean v0, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->isSelected:Z

    .line 665
    iput-object p2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->file:Ljava/io/File;

    const v1, 0x7f0502ea

    .line 666
    invoke-static {p1, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/venter/hopweb/EditorManager$FileItemCard;->setStrokeColor(I)V

    const/high16 v2, 0x40000000    # 2.0f

    .line 667
    invoke-static {p1, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/venter/hopweb/EditorManager$FileItemCard;->setStrokeWidth(I)V

    const/high16 v2, 0x41a00000    # 20.0f

    .line 668
    invoke-static {p1, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p0, v3}, Lcom/venter/hopweb/EditorManager$FileItemCard;->setRadius(F)V

    const/4 v3, 0x1

    .line 669
    invoke-virtual {p0, v3}, Lcom/venter/hopweb/EditorManager$FileItemCard;->setClickable(Z)V

    .line 670
    invoke-virtual {p0, v3}, Lcom/venter/hopweb/EditorManager$FileItemCard;->setFocusable(Z)V

    const/4 v3, 0x0

    .line 671
    invoke-virtual {p0, v3}, Lcom/venter/hopweb/EditorManager$FileItemCard;->setCardElevation(F)V

    const v3, 0x7f05001b

    .line 672
    invoke-static {p1, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/venter/hopweb/EditorManager$FileItemCard;->setCardBackgroundColor(I)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 673
    invoke-static {p1, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-static {p1, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    .line 674
    invoke-static {p1, v3}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p1, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v7

    .line 673
    invoke-virtual {p0, v4, v6, v3, v7}, Lcom/venter/hopweb/EditorManager$FileItemCard;->setContentPadding(IIII)V

    .line 676
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->imageView:Landroid/widget/ImageView;

    .line 677
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p1, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    .line 678
    invoke-static {p1, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v4, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 677
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 679
    iget-object v2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->imageView:Landroid/widget/ImageView;

    invoke-static {p1, v5}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v2, v0, v0, v3, v0}, Lcom/venter/hopweb/u/Utils;->setMargin(Landroid/view/View;IIII)V

    .line 681
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_82

    const v2, 0x7f0700b4

    .line 683
    invoke-static {p1, v2}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    goto/16 :goto_13a

    .line 685
    :cond_82
    invoke-static {p2}, Lcom/venter/hopweb/u/Utils;->isBitmapPicture(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_93

    const v2, 0x7f0700ad

    .line 687
    invoke-static {p1, v2}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    goto/16 :goto_13a

    .line 689
    :cond_93
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".json"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_ae

    const v2, 0x7f0700af

    .line 691
    invoke-static {p1, v2}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    goto/16 :goto_13a

    .line 693
    :cond_ae
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".xml"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_c9

    const v2, 0x7f0700b1

    .line 695
    invoke-static {p1, v2}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    goto/16 :goto_13a

    .line 697
    :cond_c9
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".html"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_e3

    const v2, 0x7f0700ac

    .line 699
    invoke-static {p1, v2}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    goto :goto_13a

    .line 701
    :cond_e3
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".css"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_fd

    const v2, 0x7f0700ab

    .line 703
    invoke-static {p1, v2}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    goto :goto_13a

    .line 705
    :cond_fd
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".js"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_117

    const v2, 0x7f0700ae

    .line 707
    invoke-static {p1, v2}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    goto :goto_13a

    .line 709
    :cond_117
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, ".php"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_131

    const v2, 0x7f0700b0

    .line 711
    invoke-static {p1, v2}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    goto :goto_13a

    :cond_131
    const v2, 0x7f0700aa

    .line 715
    invoke-static {p1, v2}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iput-object v2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    .line 717
    :goto_13a
    iget-object v2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 718
    iget-object v2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    invoke-static {p1, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 719
    iget-object v2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->imageView:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 721
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->textView:Landroid/widget/TextView;

    const/high16 v3, 0x41500000    # 13.0f

    .line 722
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 723
    iget-object v2, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->textView:Landroid/widget/TextView;

    invoke-static {p1, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 724
    iget-object v1, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->textView:Landroid/widget/TextView;

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 726
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 727
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p1, 0x11

    .line 728
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 730
    iget-object p1, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 731
    iget-object p1, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->textView:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 733
    invoke-virtual {p0, p2}, Lcom/venter/hopweb/EditorManager$FileItemCard;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public select()V
    .registers 4

    const/4 v0, 0x0

    .line 738
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorManager$FileItemCard;->setClickable(Z)V

    .line 739
    iget-object v0, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/venter/hopweb/EditorManager$FileItemCard;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f05001b

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 740
    iget-object v0, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->imageView:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 741
    iget-object v0, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->textView:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/EditorManager$FileItemCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 742
    invoke-virtual {p0}, Lcom/venter/hopweb/EditorManager$FileItemCard;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0502ea

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorManager$FileItemCard;->setCardBackgroundColor(I)V

    const/4 v0, 0x1

    .line 743
    iput-boolean v0, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->isSelected:Z

    return-void
.end method

.method public unselect()V
    .registers 4

    const/4 v0, 0x1

    .line 748
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorManager$FileItemCard;->setClickable(Z)V

    .line 749
    iget-object v0, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/venter/hopweb/EditorManager$FileItemCard;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0502ea

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 750
    iget-object v0, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->imageView:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 751
    iget-object v0, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->textView:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/EditorManager$FileItemCard;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 752
    invoke-virtual {p0}, Lcom/venter/hopweb/EditorManager$FileItemCard;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f05001b

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/EditorManager$FileItemCard;->setCardBackgroundColor(I)V

    const/4 v0, 0x0

    .line 753
    iput-boolean v0, p0, Lcom/venter/hopweb/EditorManager$FileItemCard;->isSelected:Z

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda0 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda0;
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

    invoke-static {}, Lcom/venter/hopweb/EditorManager;->lambda$setFile$0()V

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda1 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->lambda$setFile$5(Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda10 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda10)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->lambda$controlOptionsMenu$13(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda11 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda11)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda11;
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

    invoke-static {}, Lcom/venter/hopweb/EditorManager;->lambda$save$20()V

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda12 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda12)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->lambda$controlOptionsMenu$14(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda13 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda13)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->lambda$controlOptionsMenu$15(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda14 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda14)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->lambda$controlOptionsMenu$16(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda15 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda15)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->lambda$controlOptionsMenu$18(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda16 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda16)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda16;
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

    invoke-static {}, Lcom/venter/hopweb/EditorManager;->lambda$closeFile$21()V

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda17 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda17)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda17;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda17;->f$0:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/venter/hopweb/EditorManager;->lambda$closeFile$22(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda18 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda18)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/io/File;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;Ljava/lang/Runnable;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda18;->f$0:Ljava/io/File;

    iput-object p2, p0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda18;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda18;->f$0:Ljava/io/File;

    iget-object v1, p0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda18;->f$1:Ljava/lang/Runnable;

    invoke-static {v0, v1}, Lcom/venter/hopweb/EditorManager;->lambda$setFile$7(Ljava/io/File;Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda19 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda19)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda19;->f$0:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda19;->f$0:Ljava/io/File;

    invoke-static {v0, p1}, Lcom/venter/hopweb/EditorManager;->lambda$addFile$25(Ljava/io/File;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda2 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->lambda$setFile$6(Landroid/view/View;)Z

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda20 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda20)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda20;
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

    invoke-static {}, Lcom/venter/hopweb/EditorManager;->lambda$controlOptionsMenu$17()V

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda21 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda21)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda21;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda21;->f$0:Ljava/lang/Runnable;

    invoke-static {v0, p1, p2}, Lcom/venter/hopweb/EditorManager;->lambda$closeFile$23(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda22 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda22)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroidx/appcompat/app/AlertDialog;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Landroidx/appcompat/app/AlertDialog;Ljava/lang/Runnable;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda22;->f$0:Landroidx/appcompat/app/AlertDialog;

    iput-object p2, p0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda22;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda22;->f$0:Landroidx/appcompat/app/AlertDialog;

    iget-object v1, p0, Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda22;->f$1:Ljava/lang/Runnable;

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/EditorManager;->lambda$closeFile$24(Landroidx/appcompat/app/AlertDialog;Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda23 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda23)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ltextwarrior/onTextChangeEvent;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    invoke-static {}, Lcom/venter/hopweb/EditorManager;->lambda$setFile$1()V

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda24 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda24)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->lambda$setFile$2(Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda25 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda25)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->lambda$setFile$3(Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda3 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/venter/filepicker/OnSelectedListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 3

    invoke-static {p1, p2}, Lcom/venter/hopweb/EditorManager;->lambda$chooseEverywherePreview$19(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda4 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-static {p1, p2}, Lcom/venter/hopweb/EditorManager;->lambda$setFile$4(Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda5 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->lambda$controlOptionsMenu$8(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda6 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda6)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->lambda$controlOptionsMenu$9(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda7 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda7)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->lambda$controlOptionsMenu$10(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda8 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda8)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->lambda$controlOptionsMenu$11(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.EditorManager$$ExternalSyntheticLambda9 (com.venter.hopweb.EditorManager$$ExternalSyntheticLambda9)
.class public final synthetic Lcom/venter/hopweb/EditorManager$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->lambda$controlOptionsMenu$12(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
