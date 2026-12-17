###### Class com.venter.hopweb.u.Vers (com.venter.hopweb.u.Vers)
.class public Lcom/venter/hopweb/u/Vers;
.super Ljava/lang/Object;
.source "Vers.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/u/Vers$FileType;
    }
.end annotation


# static fields
.field public static databaseServerHelper:Lcom/venter/hopweb/u/server/database/DatabaseServerHelper;

.field public static fileTypesIndexedArray:[Lcom/venter/hopweb/u/Vers$FileType;

.field public static hasUpdateAtBootChecking:Z

.field public static i:Lcom/venter/hopweb/u/Vers;

.field public static ideaSkyDownloadMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static ideaSkyDownloadSortArray:[I

.field public static isArm:Z

.field public static isArm64:Z

.field public static isForPlay:Z

.field public static isGlobal:Z

.field public static isPreviewWithPCMode:Z

.field public static phpServerHelper:Lcom/venter/hopweb/u/server/php/PHPServerHelper;

.field public static restoreMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public OaAdd:[[Ljava/lang/Object;

.field public OaAddJS:[[Ljava/lang/Object;

.field public OaAddPub:[[Ljava/lang/Object;

.field public cssNames:[Ljava/lang/String;

.field public galaxyStoreUrl:Ljava/lang/String;

.field public ideaSkyGlobalUrl:Ljava/lang/String;

.field public ideaSkyUrl:Ljava/lang/String;

.field public imgType:[Ljava/lang/String;

.field public isPlayingExplorerAnim:Z

.field public largeSize:F

.field public linkGitHubUrl:Ljava/lang/String;

.field public mediumSize:F

.field public playUrl:Ljava/lang/String;

.field public progressDialog:Lcom/venter/hopweb/w/ProgressDialog;

.field public serverUrl:Ljava/lang/String;

.field public smallSize:F

.field public supportWebsiteUrl:Ljava/lang/String;

.field public venterWebsiteUrl:Ljava/lang/String;

.field public webImgType:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/16 v0, 0x9

    new-array v0, v0, [Lcom/venter/hopweb/u/Vers$FileType;

    .line 60
    sget-object v1, Lcom/venter/hopweb/u/Vers$FileType;->FOLDER:Lcom/venter/hopweb/u/Vers$FileType;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    sget-object v3, Lcom/venter/hopweb/u/Vers$FileType;->TEXT:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v3, v0, v1

    const/4 v1, 0x2

    sget-object v3, Lcom/venter/hopweb/u/Vers$FileType;->HTML:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v3, v0, v1

    const/4 v1, 0x3

    sget-object v3, Lcom/venter/hopweb/u/Vers$FileType;->CSS:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v3, v0, v1

    const/4 v1, 0x4

    sget-object v3, Lcom/venter/hopweb/u/Vers$FileType;->JS:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v3, v0, v1

    const/4 v1, 0x5

    sget-object v3, Lcom/venter/hopweb/u/Vers$FileType;->PHP:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v3, v0, v1

    const/4 v1, 0x6

    sget-object v3, Lcom/venter/hopweb/u/Vers$FileType;->PHP_WEB:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v3, v0, v1

    const/4 v1, 0x7

    sget-object v3, Lcom/venter/hopweb/u/Vers$FileType;->XML:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v3, v0, v1

    const/16 v1, 0x8

    sget-object v3, Lcom/venter/hopweb/u/Vers$FileType;->JSON:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v3, v0, v1

    sput-object v0, Lcom/venter/hopweb/u/Vers;->fileTypesIndexedArray:[Lcom/venter/hopweb/u/Vers$FileType;

    const/4 v0, 0x0

    .line 219
    sput-object v0, Lcom/venter/hopweb/u/Vers;->restoreMap:Ljava/util/Map;

    .line 221
    sput-boolean v2, Lcom/venter/hopweb/u/Vers;->isPreviewWithPCMode:Z

    .line 223
    sput-object v0, Lcom/venter/hopweb/u/Vers;->ideaSkyDownloadMap:Ljava/util/Map;

    .line 225
    sput-object v0, Lcom/venter/hopweb/u/Vers;->ideaSkyDownloadSortArray:[I

    return-void
.end method

.method public constructor <init>()V
    .registers 32

    move-object/from16 v0, p0

    .line 13
    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const-string v1, ".ico"

    const-string v2, ".bmp"

    const-string v3, ".png"

    const-string v4, ".jpg"

    const-string v5, ".jpeg"

    .line 42
    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/venter/hopweb/u/Vers;->imgType:[Ljava/lang/String;

    const-string v1, ".gif"

    const-string v2, ".webp"

    const-string v3, ".svg"

    .line 43
    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/venter/hopweb/u/Vers;->webImgType:[Ljava/lang/String;

    const/16 v1, 0xa

    new-array v2, v1, [[Ljava/lang/Object;

    const/4 v3, 0x5

    .line 107
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    const v6, 0x7f100020

    .line 75
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v6, v5, v7

    const/4 v6, 0x1

    const/4 v9, 0x0

    aput-object v9, v5, v6

    const/4 v10, 0x2

    .line 102
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v8, v5, v10

    const/4 v12, 0x3

    aput-object v9, v5, v12

    const-string v13, "id=\"$\""

    const/4 v14, 0x4

    .line 78
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v13, v5, v14

    aput-object v5, v2, v7

    new-array v5, v3, [Ljava/lang/Object;

    const v13, 0x7f100026

    .line 76
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v5, v7

    const-string v13, "Class"

    aput-object v13, v5, v6

    aput-object v8, v5, v10

    aput-object v9, v5, v12

    const-string v13, "class=\"$\""

    aput-object v13, v5, v14

    aput-object v5, v2, v6

    new-array v5, v3, [Ljava/lang/Object;

    const v13, 0x7f10025a

    .line 77
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v5, v7

    const-string v13, "Style"

    aput-object v13, v5, v6

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v5, v10

    aput-object v9, v5, v12

    const-string v13, "style=\"$\""

    aput-object v13, v5, v14

    aput-object v5, v2, v10

    new-array v5, v3, [Ljava/lang/Object;

    const v13, 0x7f10002a

    .line 78
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v5, v7

    const-string v13, "Dir"

    aput-object v13, v5, v6

    aput-object v15, v5, v10

    const-string v13, "ltr|rtl|auto"

    aput-object v13, v5, v12

    const-string v13, "dir=\"$\""

    aput-object v13, v5, v14

    aput-object v5, v2, v12

    new-array v5, v3, [Ljava/lang/Object;

    const v13, 0x7f10002c

    .line 79
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v5, v7

    const-string v13, "Draggable"

    aput-object v13, v5, v6

    aput-object v15, v5, v10

    const-string v13, "true|false|auto"

    aput-object v13, v5, v12

    const-string v13, "draggable=\"$\""

    aput-object v13, v5, v14

    aput-object v5, v2, v14

    new-array v5, v3, [Ljava/lang/Object;

    const v13, 0x7f10002d

    .line 80
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v5, v7

    const-string v13, "Dropzone"

    aput-object v13, v5, v6

    aput-object v15, v5, v10

    const-string v13, "copy|move|link"

    aput-object v13, v5, v12

    const-string v13, "dropzone=\"$\""

    aput-object v13, v5, v14

    aput-object v5, v2, v3

    new-array v5, v3, [Ljava/lang/Object;

    const v13, 0x7f100023

    .line 81
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v5, v7

    const-string v13, "Accesskey"

    aput-object v13, v5, v6

    aput-object v8, v5, v10

    const v13, 0x7f100168

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v5, v12

    const-string v13, "accesskey=\"$\""

    aput-object v13, v5, v14

    const/4 v13, 0x6

    aput-object v5, v2, v13

    new-array v5, v3, [Ljava/lang/Object;

    const v16, 0x7f100027

    .line 82
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v5, v7

    const-string v16, "Contenteditable"

    aput-object v16, v5, v6

    aput-object v15, v5, v10

    const-string v16, "true|false"

    aput-object v16, v5, v12

    const-string v16, "contenteditable=\"$\""

    aput-object v16, v5, v14

    const/16 v16, 0x7

    aput-object v5, v2, v16

    new-array v5, v3, [Ljava/lang/Object;

    const v17, 0x7f10004b

    .line 83
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v5, v7

    const-string v17, "Language"

    aput-object v17, v5, v6

    aput-object v8, v5, v10

    const v17, 0x7f10016b

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v5, v12

    const-string v18, "lang=\"$\""

    aput-object v18, v5, v14

    const/16 v18, 0x8

    aput-object v5, v2, v18

    new-array v5, v3, [Ljava/lang/Object;

    const v19, 0x7f100072

    .line 84
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    aput-object v19, v5, v7

    const-string v19, "Title"

    aput-object v19, v5, v6

    aput-object v8, v5, v10

    aput-object v9, v5, v12

    const-string v19, "title=\"$\""

    aput-object v19, v5, v14

    const/16 v1, 0x9

    aput-object v5, v2, v1

    iput-object v2, v0, Lcom/venter/hopweb/u/Vers;->OaAddPub:[[Ljava/lang/Object;

    const/16 v2, 0xd

    new-array v2, v2, [[Ljava/lang/Object;

    new-array v5, v14, [Ljava/lang/Object;

    const v20, 0x7f100033

    .line 88
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    aput-object v20, v5, v7

    const-string v20, "<div>"

    aput-object v20, v5, v6

    aput-object v9, v5, v10

    const-string v20, "<div $></div>"

    aput-object v20, v5, v12

    aput-object v5, v2, v7

    new-array v5, v14, [Ljava/lang/Object;

    const v20, 0x7f10002e

    .line 89
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    aput-object v20, v5, v7

    const-string v20, "<a>"

    aput-object v20, v5, v6

    new-array v1, v3, [[Ljava/lang/Object;

    new-array v13, v3, [Ljava/lang/Object;

    const v21, 0x7f10002b

    .line 91
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v13, v7

    const-string v21, "Download"

    aput-object v21, v13, v6

    aput-object v8, v13, v10

    aput-object v9, v13, v12

    const-string v21, "download=\"$\""

    aput-object v21, v13, v14

    aput-object v13, v1, v7

    new-array v13, v3, [Ljava/lang/Object;

    const v21, 0x7f10003c

    .line 92
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v13, v7

    const-string v21, "Href"

    aput-object v21, v13, v6

    aput-object v8, v13, v10

    aput-object v9, v13, v12

    const-string v22, "href=\"$\""

    aput-object v22, v13, v14

    aput-object v13, v1, v6

    new-array v13, v3, [Ljava/lang/Object;

    const v23, 0x7f10006f

    .line 93
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    aput-object v23, v13, v7

    const-string v23, "Target"

    aput-object v23, v13, v6

    aput-object v15, v13, v10

    const-string v23, "_blank|_self|_parent|_top|new"

    aput-object v23, v13, v12

    const-string v23, "target=\"$\""

    aput-object v23, v13, v14

    aput-object v13, v1, v10

    new-array v13, v3, [Ljava/lang/Object;

    const v23, 0x7f100022

    .line 94
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    aput-object v23, v13, v7

    const-string v23, "Type"

    aput-object v23, v13, v6

    aput-object v8, v13, v10

    const v24, 0x7f100059

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    aput-object v24, v13, v12

    const-string v25, "type=\"$\""

    aput-object v25, v13, v14

    aput-object v13, v1, v12

    new-array v13, v3, [Ljava/lang/Object;

    const v26, 0x7f100021

    .line 95
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    aput-object v26, v13, v7

    const-string v26, "Rel"

    aput-object v26, v13, v6

    aput-object v15, v13, v10

    const-string v27, "alternate|stylesheet|start|next|prev|contents|index|glossary|copyright|chapter|section|subsection|appendix|help|bookmark|nofollow|licence|tag|friend"

    aput-object v27, v13, v12

    const-string v27, "rel=\"$\""

    aput-object v27, v13, v14

    aput-object v13, v1, v14

    aput-object v1, v5, v10

    const-string v1, "<a $></a>"

    aput-object v1, v5, v12

    aput-object v5, v2, v6

    new-array v1, v14, [Ljava/lang/Object;

    const v5, 0x7f100035

    .line 98
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v7

    const-string v5, "<img>"

    aput-object v5, v1, v6

    new-array v5, v14, [[Ljava/lang/Object;

    new-array v13, v3, [Ljava/lang/Object;

    const v27, 0x7f10003d

    .line 100
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    aput-object v27, v13, v7

    const-string v27, "Alt"

    aput-object v27, v13, v6

    aput-object v8, v13, v10

    aput-object v9, v13, v12

    const-string v27, "alt=\"$\""

    aput-object v27, v13, v14

    aput-object v13, v5, v7

    new-array v13, v3, [Ljava/lang/Object;

    const v27, 0x7f10003e

    .line 101
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    aput-object v27, v13, v7

    const-string v27, "Src"

    aput-object v27, v13, v6

    aput-object v8, v13, v10

    aput-object v9, v13, v12

    const-string v28, "src=\"$\""

    aput-object v28, v13, v14

    aput-object v13, v5, v6

    new-array v13, v3, [Ljava/lang/Object;

    const v29, 0x7f100288

    .line 102
    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    aput-object v29, v13, v7

    const-string v29, "Width"

    aput-object v29, v13, v6

    aput-object v11, v13, v10

    aput-object v9, v13, v12

    const-string/jumbo v29, "width=\"$\""

    aput-object v29, v13, v14

    aput-object v13, v5, v10

    new-array v13, v3, [Ljava/lang/Object;

    const v29, 0x7f100132

    .line 103
    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    aput-object v29, v13, v7

    const-string v29, "Height"

    aput-object v29, v13, v6

    aput-object v11, v13, v10

    aput-object v9, v13, v12

    const-string v29, "height=\"$\""

    aput-object v29, v13, v14

    aput-object v13, v5, v12

    aput-object v5, v1, v10

    const-string v5, "<img $/>"

    aput-object v5, v1, v12

    aput-object v1, v2, v10

    new-array v1, v14, [Ljava/lang/Object;

    const v5, 0x7f100039

    .line 105
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v7

    const-string v5, "<h1>-<h6>,<del>,<em>..."

    aput-object v5, v1, v6

    new-array v5, v6, [[Ljava/lang/Object;

    new-array v13, v3, [Ljava/lang/Object;

    const v29, 0x7f100070

    .line 107
    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    aput-object v29, v13, v7

    const-string v29, "Format"

    aput-object v29, v13, v6

    aput-object v4, v13, v10

    const-string v29, "abbr|b|bdi|bdo|blockquote|cite|code|del|dfn|em|h1|h2|h3|h4|h5|h6|i|ins|kbd|mark|meter|nobr|pre|progress|q|rp|rt|ruby|s|samp|small|strike|strong|sub|sup|time|u|var|wbr"

    aput-object v29, v13, v12

    const-string v29, "$"

    aput-object v29, v13, v14

    aput-object v13, v5, v7

    aput-object v5, v1, v10

    const-string v5, "<$>"

    aput-object v5, v1, v12

    aput-object v1, v2, v12

    new-array v1, v14, [Ljava/lang/Object;

    const v5, 0x7f100034

    .line 109
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v7

    const-string v5, "<hr>"

    aput-object v5, v1, v6

    aput-object v9, v1, v10

    const-string v5, "<hr/>"

    aput-object v5, v1, v12

    aput-object v1, v2, v14

    new-array v1, v14, [Ljava/lang/Object;

    const v5, 0x7f100032

    .line 110
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v7

    const-string v5, "<br>"

    aput-object v5, v1, v6

    aput-object v9, v1, v10

    const-string v5, "<br/>"

    aput-object v5, v1, v12

    aput-object v1, v2, v3

    new-array v1, v14, [Ljava/lang/Object;

    const v5, 0x7f10003a

    .line 111
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v7

    const-string v5, "<table>"

    aput-object v5, v1, v6

    aput-object v9, v1, v10

    aput-object v9, v1, v12

    const/4 v5, 0x6

    aput-object v1, v2, v5

    new-array v1, v14, [Ljava/lang/Object;

    const v5, 0x7f100038

    .line 113
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v7

    const-string v5, "<script>"

    aput-object v5, v1, v6

    new-array v5, v3, [[Ljava/lang/Object;

    new-array v13, v3, [Ljava/lang/Object;

    const v30, 0x7f10005c

    .line 115
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    aput-object v30, v13, v7

    const-string v30, "Async"

    aput-object v30, v13, v6

    aput-object v15, v13, v10

    const-string v30, "async"

    aput-object v30, v13, v12

    aput-object v29, v13, v14

    aput-object v13, v5, v7

    new-array v13, v3, [Ljava/lang/Object;

    const v30, 0x7f10005d

    .line 116
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    aput-object v30, v13, v7

    const-string v30, "Charset"

    aput-object v30, v13, v6

    aput-object v8, v13, v10

    const v30, 0x7f10005e

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    aput-object v30, v13, v12

    const-string v30, "charset=\"$\""

    aput-object v30, v13, v14

    aput-object v13, v5, v6

    new-array v13, v3, [Ljava/lang/Object;

    const v30, 0x7f10005f

    .line 117
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    aput-object v30, v13, v7

    const-string v30, "Defer"

    aput-object v30, v13, v6

    aput-object v15, v13, v10

    const-string v30, "defer"

    aput-object v30, v13, v12

    aput-object v29, v13, v14

    aput-object v13, v5, v10

    new-array v13, v3, [Ljava/lang/Object;

    const v30, 0x7f100060

    .line 118
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    aput-object v30, v13, v7

    aput-object v27, v13, v6

    aput-object v8, v13, v10

    aput-object v9, v13, v12

    aput-object v28, v13, v14

    aput-object v13, v5, v12

    new-array v13, v3, [Ljava/lang/Object;

    const v30, 0x7f100061

    .line 119
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    aput-object v30, v13, v7

    aput-object v23, v13, v6

    aput-object v8, v13, v10

    aput-object v24, v13, v12

    aput-object v25, v13, v14

    aput-object v13, v5, v14

    aput-object v5, v1, v10

    const-string v5, "<script $>\n    </script>"

    aput-object v5, v1, v12

    aput-object v1, v2, v16

    new-array v1, v14, [Ljava/lang/Object;

    const v5, 0x7f100037

    .line 121
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v7

    const-string v5, "<meta>"

    aput-object v5, v1, v6

    new-array v5, v14, [[Ljava/lang/Object;

    new-array v13, v3, [Ljava/lang/Object;

    const v30, 0x7f100054

    .line 123
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    aput-object v30, v13, v7

    const-string v30, "Charset"

    aput-object v30, v13, v6

    aput-object v8, v13, v10

    const v30, 0x7f10005e

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    aput-object v30, v13, v12

    const-string v30, "charset=\"$\""

    aput-object v30, v13, v14

    aput-object v13, v5, v7

    new-array v13, v3, [Ljava/lang/Object;

    const v30, 0x7f100055

    .line 124
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    aput-object v30, v13, v7

    const-string v30, "Content"

    aput-object v30, v13, v6

    aput-object v8, v13, v10

    aput-object v9, v13, v12

    const-string v30, "content=\"$\""

    aput-object v30, v13, v14

    aput-object v13, v5, v6

    new-array v13, v3, [Ljava/lang/Object;

    const v30, 0x7f100056

    .line 125
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    aput-object v30, v13, v7

    const-string v30, "Http-Equiv"

    aput-object v30, v13, v6

    aput-object v15, v13, v10

    const-string v30, "content-type|default-style|refresh"

    aput-object v30, v13, v12

    const-string v30, "http-equiv=\"$\""

    aput-object v30, v13, v14

    aput-object v13, v5, v10

    new-array v13, v3, [Ljava/lang/Object;

    const v30, 0x7f100057

    .line 126
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    aput-object v30, v13, v7

    const-string v30, "Name"

    aput-object v30, v13, v6

    aput-object v15, v13, v10

    const-string v30, "application-name|author|description|generator|keywords|theme-color|viewport"

    aput-object v30, v13, v12

    const-string v30, "name=\"$\""

    aput-object v30, v13, v14

    aput-object v13, v5, v12

    aput-object v5, v1, v10

    const-string v5, "<meta $/>"

    aput-object v5, v1, v12

    aput-object v1, v2, v18

    new-array v1, v14, [Ljava/lang/Object;

    const v5, 0x7f10004c

    .line 129
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v7

    const-string v5, "<link>"

    aput-object v5, v1, v6

    new-array v5, v14, [[Ljava/lang/Object;

    new-array v13, v3, [Ljava/lang/Object;

    const v30, 0x7f10016e

    .line 131
    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    aput-object v30, v13, v7

    aput-object v21, v13, v6

    aput-object v8, v13, v10

    aput-object v9, v13, v12

    aput-object v22, v13, v14

    aput-object v13, v5, v7

    new-array v13, v3, [Ljava/lang/Object;

    const v21, 0x7f10016f

    .line 132
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v13, v7

    const-string v21, "Hreflang"

    aput-object v21, v13, v6

    aput-object v8, v13, v10

    aput-object v17, v13, v12

    const-string v17, "hreflang=\"$\""

    aput-object v17, v13, v14

    aput-object v13, v5, v6

    new-array v13, v3, [Ljava/lang/Object;

    const v17, 0x7f100170

    .line 133
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v13, v7

    aput-object v26, v13, v6

    aput-object v4, v13, v10

    const-string v4, "alternate|author|help|icon|shortcut icon|licence|next|pingback|prefetch|prev|search|sidebar|stylesheet"

    aput-object v4, v13, v12

    const-string v4, "rel=\"$\""

    aput-object v4, v13, v14

    aput-object v13, v5, v10

    new-array v4, v3, [Ljava/lang/Object;

    const v13, 0x7f100172

    .line 134
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v7

    aput-object v23, v4, v6

    aput-object v8, v4, v10

    aput-object v24, v4, v12

    aput-object v25, v4, v14

    aput-object v4, v5, v12

    aput-object v5, v1, v10

    const-string v4, "<link $/>"

    aput-object v4, v1, v12

    const/16 v4, 0x9

    aput-object v1, v2, v4

    new-array v1, v14, [Ljava/lang/Object;

    const v4, 0x7f100028

    .line 136
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v7

    const-string v4, "CSS"

    aput-object v4, v1, v6

    aput-object v9, v1, v10

    aput-object v9, v1, v12

    const/16 v4, 0xa

    aput-object v1, v2, v4

    new-array v1, v14, [Ljava/lang/Object;

    const v4, 0x7f100024

    .line 138
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v7

    const-string v4, "<audio>"

    aput-object v4, v1, v6

    const/4 v4, 0x6

    new-array v5, v4, [[Ljava/lang/Object;

    new-array v4, v3, [Ljava/lang/Object;

    const v13, 0x7f100053

    .line 140
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v7

    aput-object v27, v4, v6

    aput-object v8, v4, v10

    aput-object v9, v4, v12

    aput-object v28, v4, v14

    aput-object v4, v5, v7

    new-array v4, v3, [Ljava/lang/Object;

    const v13, 0x7f10004e

    .line 141
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v7

    const-string v13, "Autoplay"

    aput-object v13, v4, v6

    aput-object v15, v4, v10

    const-string v13, "autoplay"

    aput-object v13, v4, v12

    aput-object v29, v4, v14

    aput-object v4, v5, v6

    new-array v4, v3, [Ljava/lang/Object;

    const v13, 0x7f10004f

    .line 142
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v7

    const-string v13, "Controls"

    aput-object v13, v4, v6

    aput-object v15, v4, v10

    const-string v13, "controls"

    aput-object v13, v4, v12

    aput-object v29, v4, v14

    aput-object v4, v5, v10

    new-array v4, v3, [Ljava/lang/Object;

    const v13, 0x7f100050

    .line 143
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v7

    const-string v13, "Loop"

    aput-object v13, v4, v6

    aput-object v15, v4, v10

    const-string v13, "loop"

    aput-object v13, v4, v12

    aput-object v29, v4, v14

    aput-object v4, v5, v12

    new-array v4, v3, [Ljava/lang/Object;

    const v13, 0x7f100051

    .line 144
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v7

    const-string v13, "Muted"

    aput-object v13, v4, v6

    aput-object v15, v4, v10

    const-string v13, "muted"

    aput-object v13, v4, v12

    aput-object v29, v4, v14

    aput-object v4, v5, v14

    new-array v4, v3, [Ljava/lang/Object;

    const v13, 0x7f100052

    .line 145
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v7

    const-string v13, "Preload"

    aput-object v13, v4, v6

    aput-object v15, v4, v10

    const-string v13, "auto|metadata|none"

    aput-object v13, v4, v12

    const-string v13, "preload=\"$\""

    aput-object v13, v4, v14

    aput-object v4, v5, v3

    aput-object v5, v1, v10

    const-string v4, "<audio $></audio>"

    aput-object v4, v1, v12

    const/16 v4, 0xb

    aput-object v1, v2, v4

    new-array v1, v14, [Ljava/lang/Object;

    const v4, 0x7f100073

    .line 148
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v7

    const-string v4, "<video>"

    aput-object v4, v1, v6

    const/16 v4, 0x9

    new-array v5, v4, [[Ljava/lang/Object;

    new-array v4, v3, [Ljava/lang/Object;

    const v13, 0x7f100053

    .line 150
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v7

    aput-object v27, v4, v6

    aput-object v8, v4, v10

    aput-object v9, v4, v12

    aput-object v28, v4, v14

    aput-object v4, v5, v7

    new-array v4, v3, [Ljava/lang/Object;

    const v13, 0x7f10004e

    .line 151
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v7

    const-string v13, "Autoplay"

    aput-object v13, v4, v6

    aput-object v15, v4, v10

    const-string v13, "autoplay"

    aput-object v13, v4, v12

    aput-object v29, v4, v14

    aput-object v4, v5, v6

    new-array v4, v3, [Ljava/lang/Object;

    const v13, 0x7f10004f

    .line 152
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v7

    const-string v13, "Controls"

    aput-object v13, v4, v6

    aput-object v15, v4, v10

    const-string v13, "controls"

    aput-object v13, v4, v12

    aput-object v29, v4, v14

    aput-object v4, v5, v10

    new-array v4, v3, [Ljava/lang/Object;

    const v13, 0x7f100050

    .line 153
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v7

    const-string v13, "Loop"

    aput-object v13, v4, v6

    aput-object v15, v4, v10

    const-string v13, "loop"

    aput-object v13, v4, v12

    aput-object v29, v4, v14

    aput-object v4, v5, v12

    new-array v4, v3, [Ljava/lang/Object;

    const v13, 0x7f100051

    .line 154
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v7

    const-string v13, "Muted"

    aput-object v13, v4, v6

    aput-object v15, v4, v10

    const-string v13, "muted"

    aput-object v13, v4, v12

    aput-object v29, v4, v14

    aput-object v4, v5, v14

    new-array v4, v3, [Ljava/lang/Object;

    const v13, 0x7f100052

    .line 155
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v7

    const-string v13, "Preload"

    aput-object v13, v4, v6

    aput-object v15, v4, v10

    const-string v13, "auto|metadata|none"

    aput-object v13, v4, v12

    const-string v13, "preload=\"$\""

    aput-object v13, v4, v14

    aput-object v4, v5, v3

    new-array v4, v3, [Ljava/lang/Object;

    const v13, 0x7f100074

    .line 156
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v7

    const-string v13, "Poster"

    aput-object v13, v4, v6

    aput-object v8, v4, v10

    aput-object v9, v4, v12

    const-string v8, "poster=\"$\""

    aput-object v8, v4, v14

    const/4 v8, 0x6

    aput-object v4, v5, v8

    new-array v4, v3, [Ljava/lang/Object;

    const v8, 0x7f100288

    .line 157
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v4, v7

    const-string v8, "Width"

    aput-object v8, v4, v6

    aput-object v11, v4, v10

    aput-object v9, v4, v12

    const-string/jumbo v8, "width=\"$\""

    aput-object v8, v4, v14

    aput-object v4, v5, v16

    new-array v4, v3, [Ljava/lang/Object;

    const v8, 0x7f100132

    .line 158
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v4, v7

    const-string v8, "Height"

    aput-object v8, v4, v6

    aput-object v11, v4, v10

    aput-object v9, v4, v12

    const-string v8, "height=\"$\""

    aput-object v8, v4, v14

    aput-object v4, v5, v18

    aput-object v5, v1, v10

    const-string v4, "<video $></video>"

    aput-object v4, v1, v12

    const/16 v4, 0xc

    aput-object v1, v2, v4

    iput-object v2, v0, Lcom/venter/hopweb/u/Vers;->OaAdd:[[Ljava/lang/Object;

    const/16 v1, 0xc

    new-array v1, v1, [[Ljava/lang/Object;

    new-array v2, v10, [Ljava/lang/Object;

    const v4, 0x7f100048

    .line 166
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v7

    const-string/jumbo v4, "window.location.href= string_url ;"

    aput-object v4, v2, v6

    aput-object v2, v1, v7

    new-array v2, v10, [Ljava/lang/Object;

    const v4, 0x7f100042

    .line 167
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v7

    const-string/jumbo v4, "window.history.back();"

    aput-object v4, v2, v6

    aput-object v2, v1, v6

    new-array v2, v10, [Ljava/lang/Object;

    const v4, 0x7f100047

    .line 168
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v7

    const-string/jumbo v4, "window.history.forward();"

    aput-object v4, v2, v6

    aput-object v2, v1, v10

    new-array v2, v10, [Ljava/lang/Object;

    const v4, 0x7f100046

    .line 169
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v7

    const-string v4, "document.getElementById( string_id );"

    aput-object v4, v2, v6

    aput-object v2, v1, v12

    new-array v2, v10, [Ljava/lang/Object;

    const v4, 0x7f100045

    .line 170
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v7

    const-string v4, "document.getElementsByClassName( string_className );"

    aput-object v4, v2, v6

    aput-object v2, v1, v14

    new-array v2, v10, [Ljava/lang/Object;

    const v4, 0x7f100043

    .line 171
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v7

    const-string v4, "document.getElementById( string_id ).parentNode.appendChild(document.createElement( string_element ));"

    aput-object v4, v2, v6

    aput-object v2, v1, v3

    new-array v2, v10, [Ljava/lang/Object;

    const v3, 0x7f10004a

    .line 172
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    const-string v3, "document.getElementById( string_id ).parentNode.removeChild(document.getElementById( string_id ));"

    aput-object v3, v2, v6

    const/4 v3, 0x6

    aput-object v2, v1, v3

    new-array v2, v10, [Ljava/lang/Object;

    const v3, 0x7f100041

    .line 173
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    const-string v3, "alert( string_msg );"

    aput-object v3, v2, v6

    aput-object v2, v1, v16

    new-array v2, v10, [Ljava/lang/Object;

    const v3, 0x7f100049

    .line 174
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    const-string v3, "console.log( string_log );"

    aput-object v3, v2, v6

    aput-object v2, v1, v18

    new-array v2, v10, [Ljava/lang/Object;

    const v3, 0x7f100044

    .line 175
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    const-string/jumbo v3, "window.external.addFavorite( string_url , string_name );"

    aput-object v3, v2, v6

    const/16 v3, 0x9

    aput-object v2, v1, v3

    new-array v2, v10, [Ljava/lang/Object;

    const v3, 0x7f100040

    .line 176
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    const-string v3, "parseInt( string , num_radix );"

    aput-object v3, v2, v6

    const/16 v3, 0xa

    aput-object v2, v1, v3

    new-array v2, v10, [Ljava/lang/Object;

    const v3, 0x7f10003f

    .line 177
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    const-string v3, "parseFloat( string , num_radix );"

    aput-object v3, v2, v6

    const/16 v3, 0xb

    aput-object v2, v1, v3

    iput-object v1, v0, Lcom/venter/hopweb/u/Vers;->OaAddJS:[[Ljava/lang/Object;

    const-string v1, "https://play.google.com/store/apps/details?id=com.venter.hopweb"

    .line 180
    iput-object v1, v0, Lcom/venter/hopweb/u/Vers;->playUrl:Ljava/lang/String;

    const-string v1, "https://galaxy.store/hopweb"

    .line 181
    iput-object v1, v0, Lcom/venter/hopweb/u/Vers;->galaxyStoreUrl:Ljava/lang/String;

    const-string v1, "https://venter.top/hopweb/"

    .line 182
    iput-object v1, v0, Lcom/venter/hopweb/u/Vers;->supportWebsiteUrl:Ljava/lang/String;

    const-string v1, "https://venter.top/"

    .line 183
    iput-object v1, v0, Lcom/venter/hopweb/u/Vers;->venterWebsiteUrl:Ljava/lang/String;

    const-string v1, "https://dev.azure.com/venter-azure/e22c28f5-0a4d-4c87-b91f-4344981b17d7/_apis/git/repositories/5208349f-42f7-4437-8784-0ae66e66a14c/items?path=/server/hopweb/"

    .line 184
    iput-object v1, v0, Lcom/venter/hopweb/u/Vers;->serverUrl:Ljava/lang/String;

    const-string v1, "https://dev.azure.com/venter-azure/608dd287-b72f-479c-b6b3-280bbf4e0e0f/_apis/git/repositories/77366e4e-8c15-46b7-8761-95bac3532138/items?path=/"

    .line 185
    iput-object v1, v0, Lcom/venter/hopweb/u/Vers;->ideaSkyUrl:Ljava/lang/String;

    const-string v1, "https://dev.azure.com/venter-azure/88c2c166-781d-4ec1-815a-5f27f51093d0/_apis/git/repositories/d27d9fcb-92a5-4494-8a43-6aee721b03a2/items?path=/"

    .line 186
    iput-object v1, v0, Lcom/venter/hopweb/u/Vers;->ideaSkyGlobalUrl:Ljava/lang/String;

    .line 201
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/venter/hopweb/u/Vers;->supportWebsiteUrl:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "doc/language-selector.html#link-github"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/venter/hopweb/u/Vers;->linkGitHubUrl:Ljava/lang/String;

    .line 203
    iput-boolean v7, v0, Lcom/venter/hopweb/u/Vers;->isPlayingExplorerAnim:Z

    const/high16 v1, 0x41a00000    # 20.0f

    .line 205
    iput v1, v0, Lcom/venter/hopweb/u/Vers;->largeSize:F

    const/high16 v1, 0x41800000    # 16.0f

    .line 206
    iput v1, v0, Lcom/venter/hopweb/u/Vers;->mediumSize:F

    const/high16 v1, 0x41500000    # 13.0f

    .line 207
    iput v1, v0, Lcom/venter/hopweb/u/Vers;->smallSize:F

    return-void
.end method

.method public static getClubIDFile(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 38
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "club_id_inf.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static getProjectsFolder()Ljava/io/File;
    .registers 3

    .line 33
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/venter/hopweb/u/Vers;->getVenterFolder()Ljava/io/File;

    move-result-object v1

    const-string v2, "HopWeb/Projects"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static getVenterFolder()Ljava/io/File;
    .registers 3

    .line 28
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "Venter"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getHWFavicon(Landroid/content/Context;)Ljava/io/File;
    .registers 4

    .line 23
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v1, "doc_icon.png"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public updateInfUrl()Ljava/lang/String;
    .registers 4

    .line 190
    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-eqz v0, :cond_7

    const-string v0, "update_galaxystore"

    goto :goto_9

    :cond_7
    const-string v0, "update"

    .line 191
    :goto_9
    sget-boolean v1, Lcom/venter/hopweb/u/Vers;->isForPlay:Z

    if-eqz v1, :cond_f

    const-string v0, "update_playstore"

    .line 192
    :cond_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/venter/hopweb/u/Vers;->serverUrl:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/lastest_version.txt"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public updateUrl()Ljava/lang/String;
    .registers 4

    .line 197
    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-eqz v0, :cond_7

    const-string v0, "update_galaxystore"

    goto :goto_9

    :cond_7
    const-string v0, "update"

    .line 198
    :goto_9
    sget-boolean v1, Lcom/venter/hopweb/u/Vers;->isForPlay:Z

    if-eqz v1, :cond_f

    const-string v0, "update_playstore"

    .line 199
    :cond_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/venter/hopweb/u/Vers;->serverUrl:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/update_url.txt"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.venter.hopweb.u.Vers.FileType (com.venter.hopweb.u.Vers$FileType)
.class public final enum Lcom/venter/hopweb/u/Vers$FileType;
.super Ljava/lang/Enum;
.source "Vers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/u/Vers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FileType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/venter/hopweb/u/Vers$FileType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/venter/hopweb/u/Vers$FileType;

.field public static final enum CSS:Lcom/venter/hopweb/u/Vers$FileType;

.field public static final enum FOLDER:Lcom/venter/hopweb/u/Vers$FileType;

.field public static final enum HTML:Lcom/venter/hopweb/u/Vers$FileType;

.field public static final enum JS:Lcom/venter/hopweb/u/Vers$FileType;

.field public static final enum JSON:Lcom/venter/hopweb/u/Vers$FileType;

.field public static final enum PHP:Lcom/venter/hopweb/u/Vers$FileType;

.field public static final enum PHP_WEB:Lcom/venter/hopweb/u/Vers$FileType;

.field public static final enum TEXT:Lcom/venter/hopweb/u/Vers$FileType;

.field public static final enum XML:Lcom/venter/hopweb/u/Vers$FileType;


# direct methods
.method private static synthetic $values()[Lcom/venter/hopweb/u/Vers$FileType;
    .registers 3

    const/16 v0, 0x9

    new-array v0, v0, [Lcom/venter/hopweb/u/Vers$FileType;

    const/4 v1, 0x0

    .line 47
    sget-object v2, Lcom/venter/hopweb/u/Vers$FileType;->FOLDER:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Lcom/venter/hopweb/u/Vers$FileType;->TEXT:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    sget-object v2, Lcom/venter/hopweb/u/Vers$FileType;->HTML:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    sget-object v2, Lcom/venter/hopweb/u/Vers$FileType;->CSS:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    sget-object v2, Lcom/venter/hopweb/u/Vers$FileType;->JS:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    sget-object v2, Lcom/venter/hopweb/u/Vers$FileType;->PHP:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/venter/hopweb/u/Vers$FileType;->PHP_WEB:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/venter/hopweb/u/Vers$FileType;->XML:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/venter/hopweb/u/Vers$FileType;->JSON:Lcom/venter/hopweb/u/Vers$FileType;

    aput-object v2, v0, v1

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 49
    new-instance v0, Lcom/venter/hopweb/u/Vers$FileType;

    const-string v1, "FOLDER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/venter/hopweb/u/Vers$FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/venter/hopweb/u/Vers$FileType;->FOLDER:Lcom/venter/hopweb/u/Vers$FileType;

    .line 50
    new-instance v0, Lcom/venter/hopweb/u/Vers$FileType;

    const-string v1, "TEXT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/venter/hopweb/u/Vers$FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/venter/hopweb/u/Vers$FileType;->TEXT:Lcom/venter/hopweb/u/Vers$FileType;

    .line 51
    new-instance v0, Lcom/venter/hopweb/u/Vers$FileType;

    const-string v1, "HTML"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/venter/hopweb/u/Vers$FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/venter/hopweb/u/Vers$FileType;->HTML:Lcom/venter/hopweb/u/Vers$FileType;

    .line 52
    new-instance v0, Lcom/venter/hopweb/u/Vers$FileType;

    const-string v1, "CSS"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/venter/hopweb/u/Vers$FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/venter/hopweb/u/Vers$FileType;->CSS:Lcom/venter/hopweb/u/Vers$FileType;

    .line 53
    new-instance v0, Lcom/venter/hopweb/u/Vers$FileType;

    const-string v1, "JS"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/venter/hopweb/u/Vers$FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/venter/hopweb/u/Vers$FileType;->JS:Lcom/venter/hopweb/u/Vers$FileType;

    .line 54
    new-instance v0, Lcom/venter/hopweb/u/Vers$FileType;

    const-string v1, "PHP"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/venter/hopweb/u/Vers$FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/venter/hopweb/u/Vers$FileType;->PHP:Lcom/venter/hopweb/u/Vers$FileType;

    .line 55
    new-instance v0, Lcom/venter/hopweb/u/Vers$FileType;

    const-string v1, "PHP_WEB"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/venter/hopweb/u/Vers$FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/venter/hopweb/u/Vers$FileType;->PHP_WEB:Lcom/venter/hopweb/u/Vers$FileType;

    .line 56
    new-instance v0, Lcom/venter/hopweb/u/Vers$FileType;

    const-string v1, "XML"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/venter/hopweb/u/Vers$FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/venter/hopweb/u/Vers$FileType;->XML:Lcom/venter/hopweb/u/Vers$FileType;

    .line 57
    new-instance v0, Lcom/venter/hopweb/u/Vers$FileType;

    const-string v1, "JSON"

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lcom/venter/hopweb/u/Vers$FileType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/venter/hopweb/u/Vers$FileType;->JSON:Lcom/venter/hopweb/u/Vers$FileType;

    .line 47
    invoke-static {}, Lcom/venter/hopweb/u/Vers$FileType;->$values()[Lcom/venter/hopweb/u/Vers$FileType;

    move-result-object v0

    sput-object v0, Lcom/venter/hopweb/u/Vers$FileType;->$VALUES:[Lcom/venter/hopweb/u/Vers$FileType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 47
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/venter/hopweb/u/Vers$FileType;
    .registers 2

    .line 47
    const-class v0, Lcom/venter/hopweb/u/Vers$FileType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/venter/hopweb/u/Vers$FileType;

    return-object p0
.end method

.method public static values()[Lcom/venter/hopweb/u/Vers$FileType;
    .registers 1

    .line 47
    sget-object v0, Lcom/venter/hopweb/u/Vers$FileType;->$VALUES:[Lcom/venter/hopweb/u/Vers$FileType;

    invoke-virtual {v0}, [Lcom/venter/hopweb/u/Vers$FileType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/venter/hopweb/u/Vers$FileType;

    return-object v0
.end method
