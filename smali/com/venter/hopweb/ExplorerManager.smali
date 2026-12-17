###### Class com.venter.hopweb.ExplorerManager (com.venter.hopweb.ExplorerManager)
.class public Lcom/venter/hopweb/ExplorerManager;
.super Ljava/lang/Object;
.source "ExplorerManager.java"


# static fields
.field public static activity:Landroid/app/Activity;

.field private static animationIn:Landroid/view/animation/Animation;

.field private static animationOut:Landroid/view/animation/Animation;

.field public static blurBGView:Landroid/view/View;

.field public static explorer:Landroid/widget/LinearLayout;

.field public static explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

.field public static fileType:Lcom/venter/hopweb/u/Vers$FileType;

.field private static importMediaFileResultLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field

.field private static pathTv:Landroid/widget/TextView;

.field private static pathTvHsv:Landroid/widget/HorizontalScrollView;

.field public static projectFile:Ljava/io/File;

.field public static rootLayout:Landroid/view/ViewGroup;

.field public static title:Ljava/lang/String;

.field private static titleTv:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$sfgetpathTvHsv()Landroid/widget/HorizontalScrollView;
    .registers 1

    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->pathTvHsv:Landroid/widget/HorizontalScrollView;

    return-object v0
.end method

.method public constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createNewFile()V
    .registers 15

    .line 154
    sget-object v0, Lcom/venter/hopweb/u/Vers$FileType;->HTML:Lcom/venter/hopweb/u/Vers$FileType;

    sput-object v0, Lcom/venter/hopweb/ExplorerManager;->fileType:Lcom/venter/hopweb/u/Vers$FileType;

    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/String;

    .line 155
    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v2, 0x7f10011e

    .line 156
    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v3, 0x7f1000dc

    .line 157
    invoke-virtual {v1, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v4, 0x7f1000de

    .line 158
    invoke-virtual {v1, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v0, v4

    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v5, 0x7f1000db

    .line 159
    invoke-virtual {v1, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x3

    aput-object v1, v0, v5

    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v5, 0x7f1000df

    .line 160
    invoke-virtual {v1, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x4

    aput-object v1, v0, v5

    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v5, 0x7f1000e1

    .line 161
    invoke-virtual {v1, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x5

    aput-object v1, v0, v5

    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v5, 0x7f1000e2

    .line 162
    invoke-virtual {v1, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x6

    aput-object v1, v0, v5

    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v5, 0x7f1000e3

    .line 163
    invoke-virtual {v1, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x7

    aput-object v1, v0, v5

    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v5, 0x7f1000e0

    .line 164
    invoke-virtual {v1, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v5, 0x8

    aput-object v1, v0, v5

    const-string v6, ""

    const-string v7, ""

    const-string v8, ".html"

    const-string v9, ".css"

    const-string v10, ".js"

    const-string v11, ".php"

    const-string v12, ".php"

    const-string v13, ".xml"

    const-string v14, ".json"

    .line 166
    filled-new-array/range {v6 .. v14}, [Ljava/lang/String;

    move-result-object v1

    .line 178
    new-instance v5, Landroid/widget/LinearLayout;

    sget-object v6, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 179
    sget-object v6, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v6, v7}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    sget-object v8, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-static {v8, v7}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v8

    sget-object v9, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    .line 180
    invoke-static {v9, v7}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v9

    sget-object v10, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-static {v10, v7}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v7

    .line 179
    invoke-virtual {v5, v6, v8, v9, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 181
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 183
    new-instance v6, Landroid/widget/LinearLayout;

    sget-object v7, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 184
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 186
    new-instance v2, Landroid/widget/EditText;

    sget-object v7, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-direct {v2, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 187
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v8, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v7}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v7, 0x7f1001e4

    .line 189
    invoke-virtual {v2, v7}, Landroid/widget/EditText;->setText(I)V

    .line 190
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 192
    new-instance v7, Landroid/widget/TextView;

    sget-object v8, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 193
    sget-object v8, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v9, 0x7f05001c

    invoke-static {v8, v9}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 194
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 196
    new-instance v8, Lcom/venter/hopweb/w/base/SelectionLayout;

    sget-object v9, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    new-instance v10, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda3;

    invoke-direct {v10, v7, v1}, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda3;-><init>(Landroid/widget/TextView;[Ljava/lang/String;)V

    invoke-direct {v8, v9, v0, v10, v3}, Lcom/venter/hopweb/w/base/SelectionLayout;-><init>(Landroid/content/Context;[Ljava/lang/String;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;Z)V

    .line 200
    invoke-virtual {v8, v4}, Lcom/venter/hopweb/w/base/SelectionLayout;->setSelection(I)V

    .line 202
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 203
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 205
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 206
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v3, 0x7f1000dd

    invoke-virtual {v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 207
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {v1, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 208
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v3, 0x104000a

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 209
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    const/4 v1, -0x1

    .line 210
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    new-instance v3, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda4;

    invoke-direct {v3, v2, v0}, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda4;-><init>(Landroid/widget/EditText;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static hideExplorer(Z)V
    .registers 3

    .line 123
    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->explorer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_a

    return-void

    :cond_a
    if-eqz p0, :cond_12

    .line 126
    sget-object p0, Lcom/venter/hopweb/ExplorerManager;->explorer:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 129
    :cond_12
    sget-object p0, Lcom/venter/hopweb/ExplorerManager;->explorer:Landroid/widget/LinearLayout;

    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->animationOut:Landroid/view/animation/Animation;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 130
    sget-object p0, Lcom/venter/hopweb/ExplorerManager;->animationOut:Landroid/view/animation/Animation;

    new-instance v0, Lcom/venter/hopweb/ExplorerManager$2;

    invoke-direct {v0}, Lcom/venter/hopweb/ExplorerManager$2;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static importFile()V
    .registers 5

    .line 287
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 288
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f100149

    .line 289
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    sget-object v3, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v4, 0x7f10014a

    .line 291
    invoke-virtual {v3, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v4, 0x7f10014b

    .line 292
    invoke-virtual {v3, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    new-instance v3, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda1;-><init>()V

    .line 290
    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 342
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method public static init(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/io/File;Landroid/widget/LinearLayout;Landroid/widget/HorizontalScrollView;Lcom/venter/hopweb/explorer/ExplorerView;Landroid/view/View;Landroid/view/ViewGroup;Landroidx/activity/result/ActivityResultLauncher;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/widget/TextView;",
            "Landroid/widget/TextView;",
            "Ljava/io/File;",
            "Landroid/widget/LinearLayout;",
            "Landroid/widget/HorizontalScrollView;",
            "Lcom/venter/hopweb/explorer/ExplorerView;",
            "Landroid/view/View;",
            "Landroid/view/ViewGroup;",
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Landroid/content/Intent;",
            ">;)V"
        }
    .end annotation

    .line 56
    sput-object p1, Lcom/venter/hopweb/ExplorerManager;->titleTv:Landroid/widget/TextView;

    .line 57
    sput-object p2, Lcom/venter/hopweb/ExplorerManager;->pathTv:Landroid/widget/TextView;

    const/4 p1, 0x0

    .line 58
    sput-object p1, Lcom/venter/hopweb/ExplorerManager;->title:Ljava/lang/String;

    .line 59
    sput-object p5, Lcom/venter/hopweb/ExplorerManager;->pathTvHsv:Landroid/widget/HorizontalScrollView;

    .line 60
    sput-object p3, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    .line 61
    sput-object p4, Lcom/venter/hopweb/ExplorerManager;->explorer:Landroid/widget/LinearLayout;

    .line 62
    sput-object p6, Lcom/venter/hopweb/ExplorerManager;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    .line 63
    sput-object p7, Lcom/venter/hopweb/ExplorerManager;->blurBGView:Landroid/view/View;

    .line 64
    sput-object p8, Lcom/venter/hopweb/ExplorerManager;->rootLayout:Landroid/view/ViewGroup;

    .line 65
    sput-object p9, Lcom/venter/hopweb/ExplorerManager;->importMediaFileResultLauncher:Landroidx/activity/result/ActivityResultLauncher;

    .line 67
    sput-object p0, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    .line 70
    :try_start_17
    invoke-static {}, Lcom/venter/hopweb/ExplorerManager;->reGetTitle()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_1a} :catch_1b

    goto :goto_1f

    :catch_1b
    move-exception p2

    .line 72
    invoke-static {p0, p2}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_1f
    const p2, 0x7f01001c

    .line 75
    invoke-static {p0, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p2

    sput-object p2, Lcom/venter/hopweb/ExplorerManager;->animationIn:Landroid/view/animation/Animation;

    const p2, 0x7f01001d

    .line 76
    invoke-static {p0, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p0

    sput-object p0, Lcom/venter/hopweb/ExplorerManager;->animationOut:Landroid/view/animation/Animation;

    .line 78
    sget-object p0, Lcom/venter/hopweb/EditorManager;->everywherePreviewFile:Ljava/io/File;

    if-nez p0, :cond_59

    .line 79
    new-instance p0, Ljava/io/File;

    const-string p2, "index.html"

    invoke-direct {p0, p3, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object p0, Lcom/venter/hopweb/EditorManager;->everywherePreviewFile:Ljava/io/File;

    .line 80
    sget-object p0, Lcom/venter/hopweb/EditorManager;->everywherePreviewFile:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_4f

    .line 81
    new-instance p0, Ljava/io/File;

    const-string p2, "index.php"

    invoke-direct {p0, p3, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object p0, Lcom/venter/hopweb/EditorManager;->everywherePreviewFile:Ljava/io/File;

    .line 82
    :cond_4f
    sget-object p0, Lcom/venter/hopweb/EditorManager;->everywherePreviewFile:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_59

    .line 83
    sput-object p1, Lcom/venter/hopweb/EditorManager;->everywherePreviewFile:Ljava/io/File;

    :cond_59
    return-void
.end method

.method static synthetic lambda$createNewFile$0(Landroid/widget/TextView;[Ljava/lang/String;I)V
    .registers 3

    .line 197
    aget-object p1, p1, p2

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 198
    sget-object p0, Lcom/venter/hopweb/u/Vers;->fileTypesIndexedArray:[Lcom/venter/hopweb/u/Vers$FileType;

    aget-object p0, p0, p2

    sput-object p0, Lcom/venter/hopweb/ExplorerManager;->fileType:Lcom/venter/hopweb/u/Vers$FileType;

    return-void
.end method

.method static synthetic lambda$createNewFile$1(Landroid/widget/EditText;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V
    .registers 8

    .line 211
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_15

    return-void

    .line 216
    :cond_15
    sget-object p2, Lcom/venter/hopweb/ExplorerManager$4;->$SwitchMap$com$venter$hopweb$u$Vers$FileType:[I

    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->fileType:Lcom/venter/hopweb/u/Vers$FileType;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/Vers$FileType;->ordinal()I

    move-result v1

    aget p2, p2, v1

    const-string v1, "none"

    const-string v2, ".php"

    const-string v3, ".html"

    const-string v4, "create_html"

    packed-switch p2, :pswitch_data_c0

    :pswitch_2a
    move-object v2, v3

    goto :goto_4b

    :pswitch_2c
    move-object v2, v0

    move-object v4, v2

    goto :goto_4b

    :pswitch_2f
    move-object v2, v0

    move-object v4, v1

    goto :goto_4b

    :pswitch_32
    const-string v4, "create_json"

    const-string v2, ".json"

    goto :goto_4b

    :pswitch_37
    const-string v4, "create_xml"

    const-string v2, ".xml"

    goto :goto_4b

    :pswitch_3c
    const-string v4, "create_php_web"

    goto :goto_4b

    :pswitch_3f
    const-string v4, "create_php"

    goto :goto_4b

    :pswitch_42
    const-string v4, "create_js"

    const-string v2, ".js"

    goto :goto_4b

    :pswitch_47
    const-string v4, "create_css"

    const-string v2, ".css"

    .line 254
    :goto_4b
    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 255
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    .line 256
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_72

    .line 257
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 259
    :cond_72
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/venter/hopweb/ExplorerManager;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    iget-object v3, v3, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    invoke-direct {v2, v3, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 260
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_8a

    .line 261
    sget-object p0, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const p1, 0x7f100130

    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void

    .line 264
    :cond_8a
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 266
    :try_start_8d
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9d

    .line 267
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 268
    sget-object p0, Lcom/venter/hopweb/ExplorerManager;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    const/4 p1, 0x0

    invoke-virtual {p0, v2, p1}, Lcom/venter/hopweb/explorer/ExplorerView;->go(Ljava/io/File;Ljava/lang/String;)V

    return-void

    .line 270
    :cond_9d
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a7

    .line 272
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    goto :goto_b0

    .line 274
    :cond_a7
    sget-object p0, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/venter/hopweb/u/Utils;->copyDataToSD(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    :goto_b0
    invoke-static {v2}, Lcom/venter/hopweb/EditorManager;->setFile(Ljava/io/File;)V

    .line 279
    sget-object p0, Lcom/venter/hopweb/ExplorerManager;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    invoke-virtual {p0}, Lcom/venter/hopweb/explorer/ExplorerView;->refresh()V
    :try_end_b8
    .catch Ljava/lang/Exception; {:try_start_8d .. :try_end_b8} :catch_b9

    goto :goto_bf

    :catch_b9
    move-exception p0

    .line 281
    sget-object p1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    :goto_bf
    return-void

    :pswitch_data_c0
    .packed-switch 0x1
        :pswitch_2a
        :pswitch_47
        :pswitch_42
        :pswitch_3f
        :pswitch_3c
        :pswitch_37
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
    .end packed-switch
.end method

.method static synthetic lambda$importFile$2(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 316
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 318
    :try_start_3
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->copyFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 319
    sget-object p0, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const p1, 0x7f10014d

    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_16} :catch_17

    goto :goto_1d

    :catch_17
    move-exception p0

    .line 321
    sget-object p1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    .line 323
    :goto_1d
    sget-object p0, Lcom/venter/hopweb/ExplorerManager;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    invoke-virtual {p0}, Lcom/venter/hopweb/explorer/ExplorerView;->refresh()V

    return-void
.end method

.method static synthetic lambda$importFile$3(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 8

    .line 307
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    iget-object v1, v1, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 308
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_66

    .line 309
    new-instance v1, Lcom/venter/hopweb/w/Dl;

    sget-object v2, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 310
    iget-object v2, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v3, 0x7f10021d

    .line 311
    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v5, 0x7f100130

    .line 312
    invoke-virtual {v4, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v5, 0x7f100287

    .line 314
    invoke-virtual {v4, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 312
    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p1, v0}, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda2;-><init>(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;Ljava/io/File;)V

    const p0, 0x1040013

    .line 315
    invoke-virtual {v2, p0, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const/high16 p1, 0x1040000

    const/4 v0, 0x0

    .line 325
    invoke-virtual {p0, p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 326
    invoke-virtual {v1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    goto :goto_88

    .line 329
    :cond_66
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 331
    :try_start_69
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->copyFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    sget-object p0, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const p1, 0x7f10014d

    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V
    :try_end_7c
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_7c} :catch_7d

    goto :goto_83

    :catch_7d
    move-exception p0

    .line 334
    sget-object p1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-static {p1, p0}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    .line 336
    :goto_83
    sget-object p0, Lcom/venter/hopweb/ExplorerManager;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    invoke-virtual {p0}, Lcom/venter/hopweb/explorer/ExplorerView;->refresh()V

    :goto_88
    return-void
.end method

.method static synthetic lambda$importFile$4(Landroid/content/DialogInterface;I)V
    .registers 3

    if-nez p1, :cond_19

    .line 296
    new-instance p0, Landroid/content/Intent;

    const-string p1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p1, "android.intent.category.OPENABLE"

    .line 297
    invoke-virtual {p0, p1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "*/*"

    .line 298
    invoke-virtual {p0, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 299
    sget-object p1, Lcom/venter/hopweb/ExplorerManager;->importMediaFileResultLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {p1, p0}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    goto :goto_43

    :cond_19
    const/4 p0, 0x1

    if-ne p1, p0, :cond_43

    .line 303
    new-instance p0, Lcom/venter/filepicker/FilePicker;

    sget-object p1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    move-object v0, p1

    check-cast v0, Lcom/venter/hopweb/EditorActivity;

    iget-boolean v0, v0, Lcom/venter/hopweb/EditorActivity;->isNightMode:Z

    invoke-direct {p0, p1, v0}, Lcom/venter/filepicker/FilePicker;-><init>(Landroid/content/Context;Z)V

    const/4 p1, 0x0

    .line 304
    invoke-virtual {p0, p1}, Lcom/venter/filepicker/FilePicker;->setForPickingFolder(Z)V

    .line 305
    sget-object p1, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v0, 0x7f100149

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/venter/filepicker/FilePicker;->setDialogTitle(Ljava/lang/String;)V

    .line 306
    new-instance p1, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, p1}, Lcom/venter/filepicker/FilePicker;->setOnSelectedListener(Lcom/venter/filepicker/OnSelectedListener;)V

    .line 339
    invoke-virtual {p0}, Lcom/venter/filepicker/FilePicker;->show()V

    :cond_43
    :goto_43
    return-void
.end method

.method public static reGetTitle()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 359
    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/ExplorerManager;->title:Ljava/lang/String;

    .line 360
    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->titleTv:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static showExplorer(Z)V
    .registers 6

    .line 88
    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->blurBGView:Landroid/view/View;

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    sget-object v2, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget-object v3, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-static {v3}, Ljp/wasabeef/blurry/Blurry;->with(Landroid/content/Context;)Ljp/wasabeef/blurry/Blurry$Composer;

    move-result-object v3

    const/16 v4, 0x8

    .line 89
    invoke-virtual {v3, v4}, Ljp/wasabeef/blurry/Blurry$Composer;->radius(I)Ljp/wasabeef/blurry/Blurry$Composer;

    move-result-object v3

    .line 90
    invoke-virtual {v3, v4}, Ljp/wasabeef/blurry/Blurry$Composer;->sampling(I)Ljp/wasabeef/blurry/Blurry$Composer;

    move-result-object v3

    sget-object v4, Lcom/venter/hopweb/ExplorerManager;->rootLayout:Landroid/view/ViewGroup;

    .line 91
    invoke-virtual {v3, v4}, Ljp/wasabeef/blurry/Blurry$Composer;->capture(Landroid/view/View;)Ljp/wasabeef/blurry/Blurry$ImageComposer;

    move-result-object v3

    invoke-virtual {v3}, Ljp/wasabeef/blurry/Blurry$ImageComposer;->get()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 88
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 92
    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->explorer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_33

    return-void

    .line 95
    :cond_33
    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->hideIME(Landroid/app/Activity;)V

    if-eqz p0, :cond_41

    .line 97
    sget-object p0, Lcom/venter/hopweb/ExplorerManager;->explorer:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 101
    :cond_41
    sget-object p0, Lcom/venter/hopweb/ExplorerManager;->explorer:Landroid/widget/LinearLayout;

    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->animationIn:Landroid/view/animation/Animation;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 102
    sget-object p0, Lcom/venter/hopweb/ExplorerManager;->animationIn:Landroid/view/animation/Animation;

    new-instance v0, Lcom/venter/hopweb/ExplorerManager$1;

    invoke-direct {v0}, Lcom/venter/hopweb/ExplorerManager$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public static updatePath()V
    .registers 4

    .line 346
    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->activity:Landroid/app/Activity;

    const v1, 0x7f10027f

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 347
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    iget-object v1, v1, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 348
    sget-object v1, Lcom/venter/hopweb/ExplorerManager;->pathTv:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 349
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 350
    new-instance v1, Lcom/venter/hopweb/ExplorerManager$3;

    invoke-direct {v1}, Lcom/venter/hopweb/ExplorerManager$3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class com.venter.hopweb.ExplorerManager.AnonymousClass1 (com.venter.hopweb.ExplorerManager$1)
.class Lcom/venter/hopweb/ExplorerManager$1;
.super Ljava/lang/Object;
.source "ExplorerManager.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/ExplorerManager;->showExplorer(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 3

    .line 110
    sget-object p1, Lcom/venter/hopweb/ExplorerManager;->explorer:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 111
    sget-object p1, Lcom/venter/hopweb/ExplorerManager;->explorer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->clearAnimation()V

    .line 112
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iput-boolean v0, p1, Lcom/venter/hopweb/u/Vers;->isPlayingExplorerAnim:Z

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 3

    .line 105
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/venter/hopweb/u/Vers;->isPlayingExplorerAnim:Z

    return-void
.end method

###### Class com.venter.hopweb.ExplorerManager.AnonymousClass2 (com.venter.hopweb.ExplorerManager$2)
.class Lcom/venter/hopweb/ExplorerManager$2;
.super Ljava/lang/Object;
.source "ExplorerManager.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/ExplorerManager;->hideExplorer(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 3

    .line 138
    sget-object p1, Lcom/venter/hopweb/ExplorerManager;->explorer:Landroid/widget/LinearLayout;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 139
    sget-object p1, Lcom/venter/hopweb/ExplorerManager;->explorer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->clearAnimation()V

    .line 141
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/venter/hopweb/u/Vers;->isPlayingExplorerAnim:Z

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 3

    .line 133
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/venter/hopweb/u/Vers;->isPlayingExplorerAnim:Z

    return-void
.end method

###### Class com.venter.hopweb.ExplorerManager.AnonymousClass3 (com.venter.hopweb.ExplorerManager$3)
.class Lcom/venter/hopweb/ExplorerManager$3;
.super Ljava/lang/Object;
.source "ExplorerManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/ExplorerManager;->updatePath()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 350
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 353
    invoke-static {}, Lcom/venter/hopweb/ExplorerManager;->-$$Nest$sfgetpathTvHsv()Landroid/widget/HorizontalScrollView;

    move-result-object v0

    const/16 v1, 0x42

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->fullScroll(I)Z

    return-void
.end method

###### Class com.venter.hopweb.ExplorerManager.AnonymousClass4 (com.venter.hopweb.ExplorerManager$4)
.class synthetic Lcom/venter/hopweb/ExplorerManager$4;
.super Ljava/lang/Object;
.source "ExplorerManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/ExplorerManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$venter$hopweb$u$Vers$FileType:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 216
    invoke-static {}, Lcom/venter/hopweb/u/Vers$FileType;->values()[Lcom/venter/hopweb/u/Vers$FileType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/venter/hopweb/ExplorerManager$4;->$SwitchMap$com$venter$hopweb$u$Vers$FileType:[I

    :try_start_9
    sget-object v1, Lcom/venter/hopweb/u/Vers$FileType;->HTML:Lcom/venter/hopweb/u/Vers$FileType;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/Vers$FileType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/venter/hopweb/ExplorerManager$4;->$SwitchMap$com$venter$hopweb$u$Vers$FileType:[I

    sget-object v1, Lcom/venter/hopweb/u/Vers$FileType;->CSS:Lcom/venter/hopweb/u/Vers$FileType;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/Vers$FileType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/venter/hopweb/ExplorerManager$4;->$SwitchMap$com$venter$hopweb$u$Vers$FileType:[I

    sget-object v1, Lcom/venter/hopweb/u/Vers$FileType;->JS:Lcom/venter/hopweb/u/Vers$FileType;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/Vers$FileType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/venter/hopweb/ExplorerManager$4;->$SwitchMap$com$venter$hopweb$u$Vers$FileType:[I

    sget-object v1, Lcom/venter/hopweb/u/Vers$FileType;->PHP:Lcom/venter/hopweb/u/Vers$FileType;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/Vers$FileType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/venter/hopweb/ExplorerManager$4;->$SwitchMap$com$venter$hopweb$u$Vers$FileType:[I

    sget-object v1, Lcom/venter/hopweb/u/Vers$FileType;->PHP_WEB:Lcom/venter/hopweb/u/Vers$FileType;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/Vers$FileType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Lcom/venter/hopweb/ExplorerManager$4;->$SwitchMap$com$venter$hopweb$u$Vers$FileType:[I

    sget-object v1, Lcom/venter/hopweb/u/Vers$FileType;->XML:Lcom/venter/hopweb/u/Vers$FileType;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/Vers$FileType;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    :try_start_49
    sget-object v0, Lcom/venter/hopweb/ExplorerManager$4;->$SwitchMap$com$venter$hopweb$u$Vers$FileType:[I

    sget-object v1, Lcom/venter/hopweb/u/Vers$FileType;->JSON:Lcom/venter/hopweb/u/Vers$FileType;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/Vers$FileType;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_54
    .catch Ljava/lang/NoSuchFieldError; {:try_start_49 .. :try_end_54} :catch_54

    :catch_54
    :try_start_54
    sget-object v0, Lcom/venter/hopweb/ExplorerManager$4;->$SwitchMap$com$venter$hopweb$u$Vers$FileType:[I

    sget-object v1, Lcom/venter/hopweb/u/Vers$FileType;->TEXT:Lcom/venter/hopweb/u/Vers$FileType;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/Vers$FileType;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_60
    .catch Ljava/lang/NoSuchFieldError; {:try_start_54 .. :try_end_60} :catch_60

    :catch_60
    :try_start_60
    sget-object v0, Lcom/venter/hopweb/ExplorerManager$4;->$SwitchMap$com$venter$hopweb$u$Vers$FileType:[I

    sget-object v1, Lcom/venter/hopweb/u/Vers$FileType;->FOLDER:Lcom/venter/hopweb/u/Vers$FileType;

    invoke-virtual {v1}, Lcom/venter/hopweb/u/Vers$FileType;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_6c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_60 .. :try_end_6c} :catch_6c

    :catch_6c
    return-void
.end method

###### Class com.venter.hopweb.ExplorerManager$$ExternalSyntheticLambda0 (com.venter.hopweb.ExplorerManager$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda0;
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

    invoke-static {p1, p2}, Lcom/venter/hopweb/ExplorerManager;->lambda$importFile$3(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    return-void
.end method

###### Class com.venter.hopweb.ExplorerManager$$ExternalSyntheticLambda1 (com.venter.hopweb.ExplorerManager$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda1;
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

    invoke-static {p1, p2}, Lcom/venter/hopweb/ExplorerManager;->lambda$importFile$4(Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.ExplorerManager$$ExternalSyntheticLambda2 (com.venter.hopweb.ExplorerManager$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroidx/appcompat/app/AlertDialog;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;Ljava/io/File;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda2;->f$0:Landroidx/appcompat/app/AlertDialog;

    iput-object p2, p0, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda2;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda2;->f$2:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    iget-object v0, p0, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda2;->f$0:Landroidx/appcompat/app/AlertDialog;

    iget-object v1, p0, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda2;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda2;->f$2:Ljava/io/File;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/venter/hopweb/ExplorerManager;->lambda$importFile$2(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.ExplorerManager$$ExternalSyntheticLambda3 (com.venter.hopweb.ExplorerManager$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;[Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda3;->f$0:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda3;->f$1:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onSelect(I)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda3;->f$0:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda3;->f$1:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/ExplorerManager;->lambda$createNewFile$0(Landroid/widget/TextView;[Ljava/lang/String;I)V

    return-void
.end method

###### Class com.venter.hopweb.ExplorerManager$$ExternalSyntheticLambda4 (com.venter.hopweb.ExplorerManager$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda4;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda4;->f$1:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda4;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/venter/hopweb/ExplorerManager$$ExternalSyntheticLambda4;->f$1:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/ExplorerManager;->lambda$createNewFile$1(Landroid/widget/EditText;Landroidx/appcompat/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method
