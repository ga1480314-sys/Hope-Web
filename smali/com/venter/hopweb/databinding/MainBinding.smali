###### Class com.venter.hopweb.databinding.MainBinding (com.venter.hopweb.databinding.MainBinding)
.class public final Lcom/venter/hopweb/databinding/MainBinding;
.super Ljava/lang/Object;
.source "MainBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final aboutButton:Landroid/widget/ImageButton;

.field public final accountButton:Landroid/widget/ImageButton;

.field public final addCardView:Lcom/google/android/material/card/MaterialCardView;

.field public final bottomLayout:Landroid/widget/LinearLayout;

.field public final gitCardView:Lcom/google/android/material/card/MaterialCardView;

.field public final homeBottomSwitcher:Lcom/venter/hopweb/w/BottomSwitcher;

.field public final homeLayout:Landroid/widget/LinearLayout;

.field public final ideaskyBottomSwitcher:Lcom/venter/hopweb/w/BottomSwitcher;

.field public final ideaskyFragmentContainerView:Landroidx/fragment/app/FragmentContainerView;

.field public final itemCup:Landroid/widget/LinearLayout;

.field public final moreProjectsButton:Landroid/widget/ImageButton;

.field public final moreProjectsLayout:Landroid/widget/LinearLayout;

.field public final noItemTextView:Landroid/widget/TextView;

.field public final projectRecycleView:Landroidx/recyclerview/widget/RecyclerView;

.field public final recoveryCardView:Landroidx/cardview/widget/CardView;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final settingButton:Landroid/widget/ImageButton;

.field public final topBar:Landroid/widget/LinearLayout;

.field public final versionSignTextView:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/LinearLayout;Lcom/google/android/material/card/MaterialCardView;Lcom/venter/hopweb/w/BottomSwitcher;Landroid/widget/LinearLayout;Lcom/venter/hopweb/w/BottomSwitcher;Landroidx/fragment/app/FragmentContainerView;Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroidx/recyclerview/widget/RecyclerView;Landroidx/cardview/widget/CardView;Landroid/widget/ImageButton;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 22

    move-object v0, p0

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    .line 105
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->rootView:Landroid/widget/LinearLayout;

    move-object v1, p2

    .line 106
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->aboutButton:Landroid/widget/ImageButton;

    move-object v1, p3

    .line 107
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->accountButton:Landroid/widget/ImageButton;

    move-object v1, p4

    .line 108
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->addCardView:Lcom/google/android/material/card/MaterialCardView;

    move-object v1, p5

    .line 109
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->bottomLayout:Landroid/widget/LinearLayout;

    move-object v1, p6

    .line 110
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->gitCardView:Lcom/google/android/material/card/MaterialCardView;

    move-object v1, p7

    .line 111
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->homeBottomSwitcher:Lcom/venter/hopweb/w/BottomSwitcher;

    move-object v1, p8

    .line 112
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->homeLayout:Landroid/widget/LinearLayout;

    move-object v1, p9

    .line 113
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->ideaskyBottomSwitcher:Lcom/venter/hopweb/w/BottomSwitcher;

    move-object v1, p10

    .line 114
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->ideaskyFragmentContainerView:Landroidx/fragment/app/FragmentContainerView;

    move-object v1, p11

    .line 115
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->itemCup:Landroid/widget/LinearLayout;

    move-object v1, p12

    .line 116
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->moreProjectsButton:Landroid/widget/ImageButton;

    move-object v1, p13

    .line 117
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->moreProjectsLayout:Landroid/widget/LinearLayout;

    move-object/from16 v1, p14

    .line 118
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->noItemTextView:Landroid/widget/TextView;

    move-object/from16 v1, p15

    .line 119
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->projectRecycleView:Landroidx/recyclerview/widget/RecyclerView;

    move-object/from16 v1, p16

    .line 120
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->recoveryCardView:Landroidx/cardview/widget/CardView;

    move-object/from16 v1, p17

    .line 121
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->settingButton:Landroid/widget/ImageButton;

    move-object/from16 v1, p18

    .line 122
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->topBar:Landroid/widget/LinearLayout;

    move-object/from16 v1, p19

    .line 123
    iput-object v1, v0, Lcom/venter/hopweb/databinding/MainBinding;->versionSignTextView:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/MainBinding;
    .registers 24

    move-object/from16 v0, p0

    const v1, 0x7f080011

    .line 154
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/widget/ImageButton;

    if-eqz v5, :cond_e9

    const v1, 0x7f080036

    .line 160
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/widget/ImageButton;

    if-eqz v6, :cond_e9

    const v1, 0x7f08004b

    .line 166
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v7, :cond_e9

    const v1, 0x7f080065

    .line 172
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Landroid/widget/LinearLayout;

    if-eqz v8, :cond_e9

    const v1, 0x7f0800f3

    .line 178
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v9, :cond_e9

    const v1, 0x7f0800fe

    .line 184
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/venter/hopweb/w/BottomSwitcher;

    if-eqz v10, :cond_e9

    const v1, 0x7f0800ff

    .line 190
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Landroid/widget/LinearLayout;

    if-eqz v11, :cond_e9

    const v1, 0x7f080104

    .line 196
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lcom/venter/hopweb/w/BottomSwitcher;

    if-eqz v12, :cond_e9

    const v1, 0x7f080108

    .line 202
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Landroidx/fragment/app/FragmentContainerView;

    if-eqz v13, :cond_e9

    const v1, 0x7f08011c

    .line 208
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Landroid/widget/LinearLayout;

    if-eqz v14, :cond_e9

    const v1, 0x7f080159

    .line 214
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Landroid/widget/ImageButton;

    if-eqz v15, :cond_e9

    const v1, 0x7f08015a

    .line 220
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Landroid/widget/LinearLayout;

    if-eqz v16, :cond_e9

    const v1, 0x7f08017f

    .line 226
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Landroid/widget/TextView;

    if-eqz v17, :cond_e9

    const v1, 0x7f0801a5

    .line 232
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v18, v2

    check-cast v18, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v18, :cond_e9

    const v1, 0x7f0801a8

    .line 238
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v19, v2

    check-cast v19, Landroidx/cardview/widget/CardView;

    if-eqz v19, :cond_e9

    const v1, 0x7f0801ea

    .line 244
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Landroid/widget/ImageButton;

    if-eqz v20, :cond_e9

    const v1, 0x7f08023f

    .line 250
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v21, v2

    check-cast v21, Landroid/widget/LinearLayout;

    if-eqz v21, :cond_e9

    const v1, 0x7f080251

    .line 256
    invoke-static {v0, v1}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object/from16 v22, v1

    check-cast v22, Landroid/widget/TextView;

    .line 258
    new-instance v1, Lcom/venter/hopweb/databinding/MainBinding;

    move-object v3, v1

    move-object v4, v0

    check-cast v4, Landroid/widget/LinearLayout;

    invoke-direct/range {v3 .. v22}, Lcom/venter/hopweb/databinding/MainBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/ImageButton;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/LinearLayout;Lcom/google/android/material/card/MaterialCardView;Lcom/venter/hopweb/w/BottomSwitcher;Landroid/widget/LinearLayout;Lcom/venter/hopweb/w/BottomSwitcher;Landroidx/fragment/app/FragmentContainerView;Landroid/widget/LinearLayout;Landroid/widget/ImageButton;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroidx/recyclerview/widget/RecyclerView;Landroidx/cardview/widget/CardView;Landroid/widget/ImageButton;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    return-object v1

    .line 264
    :cond_e9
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

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/MainBinding;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 134
    invoke-static {p0, v0, v1}, Lcom/venter/hopweb/databinding/MainBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/MainBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/MainBinding;
    .registers 5

    const v0, 0x7f0b004b

    const/4 v1, 0x0

    .line 140
    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_d

    .line 142
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 144
    :cond_d
    invoke-static {p0}, Lcom/venter/hopweb/databinding/MainBinding;->bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/MainBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2

    .line 24
    invoke-virtual {p0}, Lcom/venter/hopweb/databinding/MainBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .registers 2

    .line 129
    iget-object v0, p0, Lcom/venter/hopweb/databinding/MainBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
