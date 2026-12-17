###### Class com.venter.hopweb.databinding.IdeaSkyItemsActivityBinding (com.venter.hopweb.databinding.IdeaSkyItemsActivityBinding)
.class public final Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;
.super Ljava/lang/Object;
.source "IdeaSkyItemsActivityBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final accidentLayout:Landroid/widget/LinearLayout;

.field public final progressBar:Landroid/widget/ProgressBar;

.field public final recycleView:Landroidx/recyclerview/widget/RecyclerView;

.field public final relativeLayout:Landroid/widget/RelativeLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final tabLayout:Lcom/google/android/material/tabs/TabLayout;

.field public final toolbar:Landroidx/appcompat/widget/Toolbar;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/RelativeLayout;Lcom/google/android/material/tabs/TabLayout;Landroidx/appcompat/widget/Toolbar;)V
    .registers 8

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->rootView:Landroid/widget/LinearLayout;

    .line 49
    iput-object p2, p0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->accidentLayout:Landroid/widget/LinearLayout;

    .line 50
    iput-object p3, p0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->progressBar:Landroid/widget/ProgressBar;

    .line 51
    iput-object p4, p0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    .line 52
    iput-object p5, p0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->relativeLayout:Landroid/widget/RelativeLayout;

    .line 53
    iput-object p6, p0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    .line 54
    iput-object p7, p0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->toolbar:Landroidx/appcompat/widget/Toolbar;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;
    .registers 11

    const v0, 0x7f080035

    .line 85
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/LinearLayout;

    if-eqz v4, :cond_52

    const v0, 0x7f08019d

    .line 91
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/ProgressBar;

    if-eqz v5, :cond_52

    const v0, 0x7f0801aa

    .line 97
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v6, :cond_52

    const v0, 0x7f0801ac

    .line 103
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/RelativeLayout;

    if-eqz v7, :cond_52

    const v0, 0x7f080212

    .line 109
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/google/android/material/tabs/TabLayout;

    if-eqz v8, :cond_52

    const v0, 0x7f08023b

    .line 115
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroidx/appcompat/widget/Toolbar;

    if-eqz v9, :cond_52

    .line 120
    new-instance v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-object v3, p0

    check-cast v3, Landroid/widget/LinearLayout;

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/ProgressBar;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/RelativeLayout;Lcom/google/android/material/tabs/TabLayout;Landroidx/appcompat/widget/Toolbar;)V

    return-object v0

    .line 123
    :cond_52
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 124
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 65
    invoke-static {p0, v0, v1}, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;
    .registers 5

    const v0, 0x7f0b003f

    const/4 v1, 0x0

    .line 71
    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_d

    .line 73
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 75
    :cond_d
    invoke-static {p0}, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2

    .line 22
    invoke-virtual {p0}, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
