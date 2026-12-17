###### Class com.venter.hopweb.databinding.EditorBinding (com.venter.hopweb.databinding.EditorBinding)
.class public final Lcom/venter/hopweb/databinding/EditorBinding;
.super Ljava/lang/Object;
.source "EditorBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final autoRunLayout:Landroid/widget/LinearLayout;

.field public final autoRunMsgTextView:Landroid/widget/TextView;

.field public final autoRunTitleTextView:Landroid/widget/TextView;

.field public final backCardView:Lcom/google/android/material/card/MaterialCardView;

.field public final blurBgView:Landroid/view/View;

.field public final charsadderCup:Landroid/widget/LinearLayout;

.field public final closeSearchImageView:Landroid/widget/ImageView;

.field public final convertAppTextview:Landroid/widget/TextView;

.field public final convertAppTipCardview:Lcom/google/android/material/card/MaterialCardView;

.field public final databaseTipCardview:Lcom/google/android/material/card/MaterialCardView;

.field public final editorCup:Landroid/widget/LinearLayout;

.field public final editorNoFileTextview:Landroid/widget/TextView;

.field public final explorer:Landroid/widget/LinearLayout;

.field public final explorerClose:Landroid/widget/ImageView;

.field public final explorerContentLayout:Landroid/widget/LinearLayout;

.field public final explorerGit:Landroid/widget/ImageView;

.field public final explorerImport:Landroid/widget/ImageView;

.field public final explorerNewfile:Landroid/widget/ImageView;

.field public final explorerNoFileLayout:Landroid/widget/LinearLayout;

.field public final explorerPath:Landroid/widget/TextView;

.field public final explorerPathHsv:Landroid/widget/HorizontalScrollView;

.field public final explorerProgressbarLayout:Landroid/widget/LinearLayout;

.field public final explorerSearch:Landroid/widget/ImageView;

.field public final explorerTitle:Landroid/widget/TextView;

.field public final explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

.field public final filesListHsv:Landroid/widget/HorizontalScrollView;

.field public final filesListLayout:Landroid/widget/LinearLayout;

.field public final findNextButton:Landroid/widget/Button;

.field public final findTextEdittext:Landroid/widget/EditText;

.field public final findandreplaceCup:Landroid/widget/LinearLayout;

.field public final importFileMaterialCard:Lcom/google/android/material/card/MaterialCardView;

.field public final leftSideLayout:Landroid/widget/LinearLayout;

.field public final noFileRelativeLayout:Landroid/widget/RelativeLayout;

.field public final replaceAllButton:Landroid/widget/Button;

.field public final replaceTextEdittext:Landroid/widget/EditText;

.field public final rootContentLayout:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final searchBarLayout:Landroid/widget/LinearLayout;

.field public final searchCardView:Lcom/google/android/material/card/MaterialCardView;

.field public final searchEditText:Landroid/widget/EditText;

.field public final serverInfLayout:Landroid/widget/LinearLayout;

.field public final shareLayout:Landroid/widget/LinearLayout;

.field public final startAutoRunCardView:Lcom/google/android/material/card/MaterialCardView;

.field public final swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

.field public final toolbar:Landroidx/appcompat/widget/Toolbar;

.field public final toolsBarLayout:Landroid/widget/LinearLayout;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/google/android/material/card/MaterialCardView;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/HorizontalScrollView;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Lcom/venter/hopweb/explorer/ExplorerView;Landroid/widget/HorizontalScrollView;Landroid/widget/LinearLayout;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/LinearLayout;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/LinearLayout;Landroid/widget/RelativeLayout;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/google/android/material/card/MaterialCardView;Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;Landroidx/appcompat/widget/Toolbar;Landroid/widget/LinearLayout;)V
    .registers 49

    move-object v0, p0

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    .line 190
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->rootView:Landroid/widget/LinearLayout;

    move-object v1, p2

    .line 191
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->autoRunLayout:Landroid/widget/LinearLayout;

    move-object v1, p3

    .line 192
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->autoRunMsgTextView:Landroid/widget/TextView;

    move-object v1, p4

    .line 193
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->autoRunTitleTextView:Landroid/widget/TextView;

    move-object v1, p5

    .line 194
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->backCardView:Lcom/google/android/material/card/MaterialCardView;

    move-object v1, p6

    .line 195
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->blurBgView:Landroid/view/View;

    move-object v1, p7

    .line 196
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->charsadderCup:Landroid/widget/LinearLayout;

    move-object v1, p8

    .line 197
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->closeSearchImageView:Landroid/widget/ImageView;

    move-object v1, p9

    .line 198
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->convertAppTextview:Landroid/widget/TextView;

    move-object v1, p10

    .line 199
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->convertAppTipCardview:Lcom/google/android/material/card/MaterialCardView;

    move-object v1, p11

    .line 200
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->databaseTipCardview:Lcom/google/android/material/card/MaterialCardView;

    move-object v1, p12

    .line 201
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->editorCup:Landroid/widget/LinearLayout;

    move-object v1, p13

    .line 202
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->editorNoFileTextview:Landroid/widget/TextView;

    move-object/from16 v1, p14

    .line 203
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorer:Landroid/widget/LinearLayout;

    move-object/from16 v1, p15

    .line 204
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerClose:Landroid/widget/ImageView;

    move-object/from16 v1, p16

    .line 205
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerContentLayout:Landroid/widget/LinearLayout;

    move-object/from16 v1, p17

    .line 206
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerGit:Landroid/widget/ImageView;

    move-object/from16 v1, p18

    .line 207
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerImport:Landroid/widget/ImageView;

    move-object/from16 v1, p19

    .line 208
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerNewfile:Landroid/widget/ImageView;

    move-object/from16 v1, p20

    .line 209
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerNoFileLayout:Landroid/widget/LinearLayout;

    move-object/from16 v1, p21

    .line 210
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerPath:Landroid/widget/TextView;

    move-object/from16 v1, p22

    .line 211
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerPathHsv:Landroid/widget/HorizontalScrollView;

    move-object/from16 v1, p23

    .line 212
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerProgressbarLayout:Landroid/widget/LinearLayout;

    move-object/from16 v1, p24

    .line 213
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerSearch:Landroid/widget/ImageView;

    move-object/from16 v1, p25

    .line 214
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerTitle:Landroid/widget/TextView;

    move-object/from16 v1, p26

    .line 215
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    move-object/from16 v1, p27

    .line 216
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->filesListHsv:Landroid/widget/HorizontalScrollView;

    move-object/from16 v1, p28

    .line 217
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->filesListLayout:Landroid/widget/LinearLayout;

    move-object/from16 v1, p29

    .line 218
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->findNextButton:Landroid/widget/Button;

    move-object/from16 v1, p30

    .line 219
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->findTextEdittext:Landroid/widget/EditText;

    move-object/from16 v1, p31

    .line 220
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->findandreplaceCup:Landroid/widget/LinearLayout;

    move-object/from16 v1, p32

    .line 221
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->importFileMaterialCard:Lcom/google/android/material/card/MaterialCardView;

    move-object/from16 v1, p33

    .line 222
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->leftSideLayout:Landroid/widget/LinearLayout;

    move-object/from16 v1, p34

    .line 223
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->noFileRelativeLayout:Landroid/widget/RelativeLayout;

    move-object/from16 v1, p35

    .line 224
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->replaceAllButton:Landroid/widget/Button;

    move-object/from16 v1, p36

    .line 225
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->replaceTextEdittext:Landroid/widget/EditText;

    move-object/from16 v1, p37

    .line 226
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->rootContentLayout:Landroid/widget/LinearLayout;

    move-object/from16 v1, p38

    .line 227
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->searchBarLayout:Landroid/widget/LinearLayout;

    move-object/from16 v1, p39

    .line 228
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->searchCardView:Lcom/google/android/material/card/MaterialCardView;

    move-object/from16 v1, p40

    .line 229
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->searchEditText:Landroid/widget/EditText;

    move-object/from16 v1, p41

    .line 230
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->serverInfLayout:Landroid/widget/LinearLayout;

    move-object/from16 v1, p42

    .line 231
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->shareLayout:Landroid/widget/LinearLayout;

    move-object/from16 v1, p43

    .line 232
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->startAutoRunCardView:Lcom/google/android/material/card/MaterialCardView;

    move-object/from16 v1, p44

    .line 233
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-object/from16 v1, p45

    .line 234
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->toolbar:Landroidx/appcompat/widget/Toolbar;

    move-object/from16 v1, p46

    .line 235
    iput-object v1, v0, Lcom/venter/hopweb/databinding/EditorBinding;->toolsBarLayout:Landroid/widget/LinearLayout;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/EditorBinding;
    .registers 51

    move-object/from16 v0, p0

    const v1, 0x7f08005a

    .line 266
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_247

    const v1, 0x7f08005b

    .line 272
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/widget/TextView;

    if-eqz v6, :cond_247

    const v1, 0x7f08005c

    .line 278
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Landroid/widget/TextView;

    if-eqz v7, :cond_247

    const v1, 0x7f08005d

    .line 284
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v8, :cond_247

    const v1, 0x7f080063

    .line 290
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v9

    if-eqz v9, :cond_247

    const v1, 0x7f080071

    .line 296
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Landroid/widget/LinearLayout;

    if-eqz v10, :cond_247

    const v1, 0x7f08007f

    .line 302
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Landroid/widget/ImageView;

    if-eqz v11, :cond_247

    const v1, 0x7f08008c

    .line 308
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Landroid/widget/TextView;

    if-eqz v12, :cond_247

    const v1, 0x7f08008d

    .line 314
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v13, :cond_247

    const v1, 0x7f080096

    .line 320
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v14, :cond_247

    const v1, 0x7f0800bd

    .line 326
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Landroid/widget/LinearLayout;

    if-eqz v15, :cond_247

    const v1, 0x7f0800be

    .line 332
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Landroid/widget/TextView;

    if-eqz v16, :cond_247

    const v1, 0x7f0800c9

    .line 338
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Landroid/widget/LinearLayout;

    if-eqz v17, :cond_247

    const v1, 0x7f0800ca

    .line 344
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v18, v2

    check-cast v18, Landroid/widget/ImageView;

    if-eqz v18, :cond_247

    const v1, 0x7f0800cb

    .line 350
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v19, v2

    check-cast v19, Landroid/widget/LinearLayout;

    if-eqz v19, :cond_247

    const v1, 0x7f0800cc

    .line 356
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Landroid/widget/ImageView;

    if-eqz v20, :cond_247

    const v1, 0x7f0800cd

    .line 362
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v21, v2

    check-cast v21, Landroid/widget/ImageView;

    if-eqz v21, :cond_247

    const v1, 0x7f0800ce

    .line 368
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v22, v2

    check-cast v22, Landroid/widget/ImageView;

    if-eqz v22, :cond_247

    const v1, 0x7f0800cf

    .line 374
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v23, v2

    check-cast v23, Landroid/widget/LinearLayout;

    if-eqz v23, :cond_247

    const v1, 0x7f0800d0

    .line 380
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v24, v2

    check-cast v24, Landroid/widget/TextView;

    if-eqz v24, :cond_247

    const v1, 0x7f0800d1

    .line 386
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v25, v2

    check-cast v25, Landroid/widget/HorizontalScrollView;

    if-eqz v25, :cond_247

    const v1, 0x7f0800d2

    .line 392
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v26, v2

    check-cast v26, Landroid/widget/LinearLayout;

    if-eqz v26, :cond_247

    const v1, 0x7f0800d3

    .line 398
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v27, v2

    check-cast v27, Landroid/widget/ImageView;

    if-eqz v27, :cond_247

    const v1, 0x7f0800d4

    .line 404
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v28, v2

    check-cast v28, Landroid/widget/TextView;

    if-eqz v28, :cond_247

    const v1, 0x7f0800d5

    .line 410
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v29, v2

    check-cast v29, Lcom/venter/hopweb/explorer/ExplorerView;

    if-eqz v29, :cond_247

    const v1, 0x7f0800d9

    .line 416
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v30, v2

    check-cast v30, Landroid/widget/HorizontalScrollView;

    if-eqz v30, :cond_247

    const v1, 0x7f0800da

    .line 422
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v31, v2

    check-cast v31, Landroid/widget/LinearLayout;

    if-eqz v31, :cond_247

    const v1, 0x7f0800e1

    .line 428
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v32, v2

    check-cast v32, Landroid/widget/Button;

    if-eqz v32, :cond_247

    const v1, 0x7f0800e2

    .line 434
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v33, v2

    check-cast v33, Landroid/widget/EditText;

    if-eqz v33, :cond_247

    const v1, 0x7f0800e3

    .line 440
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v34, v2

    check-cast v34, Landroid/widget/LinearLayout;

    if-eqz v34, :cond_247

    const v1, 0x7f080112

    .line 446
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v35, v2

    check-cast v35, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v35, :cond_247

    const v1, 0x7f080127

    .line 452
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v36, v2

    check-cast v36, Landroid/widget/LinearLayout;

    if-eqz v36, :cond_247

    const v1, 0x7f08017e

    .line 458
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v37, v2

    check-cast v37, Landroid/widget/RelativeLayout;

    if-eqz v37, :cond_247

    const v1, 0x7f0801ad

    .line 464
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v38, v2

    check-cast v38, Landroid/widget/Button;

    if-eqz v38, :cond_247

    const v1, 0x7f0801ae

    .line 470
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v39, v2

    check-cast v39, Landroid/widget/EditText;

    if-eqz v39, :cond_247

    const v1, 0x7f0801ba

    .line 476
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v40, v2

    check-cast v40, Landroid/widget/LinearLayout;

    if-eqz v40, :cond_247

    const v1, 0x7f0801cc

    .line 482
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v41, v2

    check-cast v41, Landroid/widget/LinearLayout;

    if-eqz v41, :cond_247

    const v1, 0x7f0801cf

    .line 488
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v42, v2

    check-cast v42, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v42, :cond_247

    const v1, 0x7f0801d2

    .line 494
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v43, v2

    check-cast v43, Landroid/widget/EditText;

    if-eqz v43, :cond_247

    const v1, 0x7f0801e9

    .line 500
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v44, v2

    check-cast v44, Landroid/widget/LinearLayout;

    if-eqz v44, :cond_247

    const v1, 0x7f0801ec

    .line 506
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v45, v2

    check-cast v45, Landroid/widget/LinearLayout;

    if-eqz v45, :cond_247

    const v1, 0x7f080208

    .line 512
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v46, v2

    check-cast v46, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v46, :cond_247

    const v1, 0x7f080210

    .line 518
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v47, v2

    check-cast v47, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    if-eqz v47, :cond_247

    const v1, 0x7f08023b

    .line 524
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v48, v2

    check-cast v48, Landroidx/appcompat/widget/Toolbar;

    if-eqz v48, :cond_247

    const v1, 0x7f08023c

    .line 530
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v49, v2

    check-cast v49, Landroid/widget/LinearLayout;

    if-eqz v49, :cond_247

    .line 535
    new-instance v1, Lcom/venter/hopweb/databinding/EditorBinding;

    move-object v3, v1

    move-object v4, v0

    check-cast v4, Landroid/widget/LinearLayout;

    invoke-direct/range {v3 .. v49}, Lcom/venter/hopweb/databinding/EditorBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/google/android/material/card/MaterialCardView;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/HorizontalScrollView;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Lcom/venter/hopweb/explorer/ExplorerView;Landroid/widget/HorizontalScrollView;Landroid/widget/LinearLayout;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/LinearLayout;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/LinearLayout;Landroid/widget/RelativeLayout;Landroid/widget/Button;Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/EditText;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/google/android/material/card/MaterialCardView;Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;Landroidx/appcompat/widget/Toolbar;Landroid/widget/LinearLayout;)V

    return-object v1

    .line 547
    :cond_247
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    .line 548
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/EditorBinding;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 246
    invoke-static {p0, v0, v1}, Lcom/venter/hopweb/databinding/EditorBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/EditorBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/EditorBinding;
    .registers 5

    const v0, 0x7f0b0037

    const/4 v1, 0x0

    .line 252
    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_d

    .line 254
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 256
    :cond_d
    invoke-static {p0}, Lcom/venter/hopweb/databinding/EditorBinding;->bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/EditorBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2

    .line 27
    invoke-virtual {p0}, Lcom/venter/hopweb/databinding/EditorBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .registers 2

    .line 241
    iget-object v0, p0, Lcom/venter/hopweb/databinding/EditorBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
