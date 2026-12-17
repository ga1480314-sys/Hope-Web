###### Class com.venter.hopweb.databinding.IdeaSkyDetailBinding (com.venter.hopweb.databinding.IdeaSkyDetailBinding)
.class public final Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;
.super Ljava/lang/Object;
.source "IdeaSkyDetailBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final descriptionLayout:Landroid/widget/LinearLayout;

.field public final descriptionTextView:Landroid/widget/TextView;

.field public final detailLayout:Landroid/widget/LinearLayout;

.field public final downloadCardView:Lcom/google/android/material/card/MaterialCardView;

.field public final downloadNumTextView:Landroid/widget/TextView;

.field public final errorLayout:Landroid/widget/ScrollView;

.field public final forwardImageView:Landroid/widget/ImageView;

.field public final ideaskyLogoImageView:Landroid/widget/ImageView;

.field public final loadLayout:Landroid/widget/LinearLayout;

.field public final progressBar:Landroid/widget/ProgressBar;

.field public final ridLayout:Landroid/widget/LinearLayout;

.field public final ridLayout2:Landroid/widget/LinearLayout;

.field public final ridTextView:Landroid/widget/TextView;

.field public final ridTextView2:Landroid/widget/TextView;

.field private final rootView:Landroid/widget/RelativeLayout;

.field public final screenshotsLayout:Landroid/widget/LinearLayout;

.field public final shareAuthorTextView:Landroid/widget/TextView;

.field public final timeTextView:Landroid/widget/TextView;

.field public final titleTextView:Landroid/widget/TextView;

.field public final websiteCardView:Lcom/google/android/material/card/MaterialCardView;


# direct methods
.method private constructor <init>(Landroid/widget/RelativeLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/LinearLayout;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/TextView;Landroid/widget/ScrollView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/ProgressBar;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/google/android/material/card/MaterialCardView;)V
    .registers 23

    move-object v0, p0

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    .line 95
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->rootView:Landroid/widget/RelativeLayout;

    move-object v1, p2

    .line 96
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->descriptionLayout:Landroid/widget/LinearLayout;

    move-object v1, p3

    .line 97
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->descriptionTextView:Landroid/widget/TextView;

    move-object v1, p4

    .line 98
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->detailLayout:Landroid/widget/LinearLayout;

    move-object v1, p5

    .line 99
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->downloadCardView:Lcom/google/android/material/card/MaterialCardView;

    move-object v1, p6

    .line 100
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->downloadNumTextView:Landroid/widget/TextView;

    move-object v1, p7

    .line 101
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->errorLayout:Landroid/widget/ScrollView;

    move-object v1, p8

    .line 102
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->forwardImageView:Landroid/widget/ImageView;

    move-object v1, p9

    .line 103
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->ideaskyLogoImageView:Landroid/widget/ImageView;

    move-object v1, p10

    .line 104
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->loadLayout:Landroid/widget/LinearLayout;

    move-object v1, p11

    .line 105
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->progressBar:Landroid/widget/ProgressBar;

    move-object v1, p12

    .line 106
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->ridLayout:Landroid/widget/LinearLayout;

    move-object v1, p13

    .line 107
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->ridLayout2:Landroid/widget/LinearLayout;

    move-object/from16 v1, p14

    .line 108
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->ridTextView:Landroid/widget/TextView;

    move-object/from16 v1, p15

    .line 109
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->ridTextView2:Landroid/widget/TextView;

    move-object/from16 v1, p16

    .line 110
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->screenshotsLayout:Landroid/widget/LinearLayout;

    move-object/from16 v1, p17

    .line 111
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->shareAuthorTextView:Landroid/widget/TextView;

    move-object/from16 v1, p18

    .line 112
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->timeTextView:Landroid/widget/TextView;

    move-object/from16 v1, p19

    .line 113
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->titleTextView:Landroid/widget/TextView;

    move-object/from16 v1, p20

    .line 114
    iput-object v1, v0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->websiteCardView:Lcom/google/android/material/card/MaterialCardView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;
    .registers 25

    move-object/from16 v0, p0

    const v1, 0x7f08009e

    .line 145
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_f8

    const v1, 0x7f08009f

    .line 151
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/widget/TextView;

    if-eqz v6, :cond_f8

    const v1, 0x7f0800a5

    .line 157
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Landroid/widget/LinearLayout;

    if-eqz v7, :cond_f8

    const v1, 0x7f0800ad

    .line 163
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v8, :cond_f8

    const v1, 0x7f0800af

    .line 169
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Landroid/widget/TextView;

    if-eqz v9, :cond_f8

    const v1, 0x7f0800c5

    .line 175
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Landroid/widget/ScrollView;

    if-eqz v10, :cond_f8

    const v1, 0x7f0800ee

    .line 181
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Landroid/widget/ImageView;

    if-eqz v11, :cond_f8

    const v1, 0x7f08010b

    .line 187
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Landroid/widget/ImageView;

    if-eqz v12, :cond_f8

    const v1, 0x7f08012e

    .line 193
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Landroid/widget/LinearLayout;

    if-eqz v13, :cond_f8

    const v1, 0x7f08019d

    .line 199
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Landroid/widget/ProgressBar;

    if-eqz v14, :cond_f8

    const v1, 0x7f0801b1

    .line 205
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Landroid/widget/LinearLayout;

    if-eqz v15, :cond_f8

    const v1, 0x7f0801b2

    .line 211
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Landroid/widget/LinearLayout;

    if-eqz v16, :cond_f8

    const v1, 0x7f0801b3

    .line 217
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Landroid/widget/TextView;

    if-eqz v17, :cond_f8

    const v1, 0x7f0801b4

    .line 223
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v18, v2

    check-cast v18, Landroid/widget/TextView;

    if-eqz v18, :cond_f8

    const v1, 0x7f0801c4

    .line 229
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v19, v2

    check-cast v19, Landroid/widget/LinearLayout;

    if-eqz v19, :cond_f8

    const v1, 0x7f0801eb

    .line 235
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Landroid/widget/TextView;

    if-eqz v20, :cond_f8

    const v1, 0x7f080233

    .line 241
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v21, v2

    check-cast v21, Landroid/widget/TextView;

    if-eqz v21, :cond_f8

    const v1, 0x7f080239

    .line 247
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v22, v2

    check-cast v22, Landroid/widget/TextView;

    if-eqz v22, :cond_f8

    const v1, 0x7f08025b

    .line 253
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v23, v2

    check-cast v23, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v23, :cond_f8

    .line 258
    new-instance v1, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;

    move-object v3, v1

    move-object v4, v0

    check-cast v4, Landroid/widget/RelativeLayout;

    invoke-direct/range {v3 .. v23}, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;-><init>(Landroid/widget/RelativeLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/LinearLayout;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/TextView;Landroid/widget/ScrollView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/ProgressBar;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/google/android/material/card/MaterialCardView;)V

    return-object v1

    .line 264
    :cond_f8
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    .line 265
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 125
    invoke-static {p0, v0, v1}, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;
    .registers 5

    const v0, 0x7f0b003d

    const/4 v1, 0x0

    .line 131
    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_d

    .line 133
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 135
    :cond_d
    invoke-static {p0}, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2

    .line 23
    invoke-virtual {p0}, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->getRoot()Landroid/widget/RelativeLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/RelativeLayout;
    .registers 2

    .line 120
    iget-object v0, p0, Lcom/venter/hopweb/databinding/IdeaSkyDetailBinding;->rootView:Landroid/widget/RelativeLayout;

    return-object v0
.end method
