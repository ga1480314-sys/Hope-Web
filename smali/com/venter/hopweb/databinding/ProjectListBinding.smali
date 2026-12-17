###### Class com.venter.hopweb.databinding.ProjectListBinding (com.venter.hopweb.databinding.ProjectListBinding)
.class public final Lcom/venter/hopweb/databinding/ProjectListBinding;
.super Ljava/lang/Object;
.source "ProjectListBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final noResultTextView:Landroid/widget/TextView;

.field public final progressBarLayout:Landroid/widget/LinearLayout;

.field public final projectRecycleView:Landroidx/recyclerview/widget/RecyclerView;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final searchCardView:Lcom/google/android/material/card/MaterialCardView;

.field public final searchTextView:Landroid/widget/TextView;

.field public final tipCardView:Lcom/google/android/material/card/MaterialCardView;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/TextView;Lcom/google/android/material/card/MaterialCardView;)V
    .registers 8

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/venter/hopweb/databinding/ProjectListBinding;->rootView:Landroid/widget/LinearLayout;

    .line 47
    iput-object p2, p0, Lcom/venter/hopweb/databinding/ProjectListBinding;->noResultTextView:Landroid/widget/TextView;

    .line 48
    iput-object p3, p0, Lcom/venter/hopweb/databinding/ProjectListBinding;->progressBarLayout:Landroid/widget/LinearLayout;

    .line 49
    iput-object p4, p0, Lcom/venter/hopweb/databinding/ProjectListBinding;->projectRecycleView:Landroidx/recyclerview/widget/RecyclerView;

    .line 50
    iput-object p5, p0, Lcom/venter/hopweb/databinding/ProjectListBinding;->searchCardView:Lcom/google/android/material/card/MaterialCardView;

    .line 51
    iput-object p6, p0, Lcom/venter/hopweb/databinding/ProjectListBinding;->searchTextView:Landroid/widget/TextView;

    .line 52
    iput-object p7, p0, Lcom/venter/hopweb/databinding/ProjectListBinding;->tipCardView:Lcom/google/android/material/card/MaterialCardView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/ProjectListBinding;
    .registers 11

    const v0, 0x7f080180

    .line 83
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/TextView;

    if-eqz v4, :cond_52

    const v0, 0x7f08019e

    .line 89
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_52

    const v0, 0x7f0801a5

    .line 95
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v6, :cond_52

    const v0, 0x7f0801cf

    .line 101
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v7, :cond_52

    const v0, 0x7f0801d7

    .line 107
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/widget/TextView;

    if-eqz v8, :cond_52

    const v0, 0x7f080234

    .line 113
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v9, :cond_52

    .line 118
    new-instance v0, Lcom/venter/hopweb/databinding/ProjectListBinding;

    move-object v3, p0

    check-cast v3, Landroid/widget/LinearLayout;

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lcom/venter/hopweb/databinding/ProjectListBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroidx/recyclerview/widget/RecyclerView;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/TextView;Lcom/google/android/material/card/MaterialCardView;)V

    return-object v0

    .line 121
    :cond_52
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 122
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/ProjectListBinding;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 63
    invoke-static {p0, v0, v1}, Lcom/venter/hopweb/databinding/ProjectListBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/ProjectListBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/ProjectListBinding;
    .registers 5

    const v0, 0x7f0b0083

    const/4 v1, 0x0

    .line 69
    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_d

    .line 71
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 73
    :cond_d
    invoke-static {p0}, Lcom/venter/hopweb/databinding/ProjectListBinding;->bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/ProjectListBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2

    .line 20
    invoke-virtual {p0}, Lcom/venter/hopweb/databinding/ProjectListBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .registers 2

    .line 58
    iget-object v0, p0, Lcom/venter/hopweb/databinding/ProjectListBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
