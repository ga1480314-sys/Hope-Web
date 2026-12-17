###### Class com.venter.hopweb.databinding.IdeaskyUploadChooseBinding (com.venter.hopweb.databinding.IdeaskyUploadChooseBinding)
.class public final Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;
.super Ljava/lang/Object;
.source "IdeaskyUploadChooseBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final containerLayout:Landroid/widget/LinearLayout;

.field public final ideaskyCardView:Lcom/google/android/material/card/MaterialCardView;

.field public final ideaskyGlobalCardView:Lcom/google/android/material/card/MaterialCardView;

.field private final rootView:Landroid/widget/ScrollView;


# direct methods
.method private constructor <init>(Landroid/widget/ScrollView;Landroid/widget/LinearLayout;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/card/MaterialCardView;)V
    .registers 5

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;->rootView:Landroid/widget/ScrollView;

    .line 36
    iput-object p2, p0, Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;->containerLayout:Landroid/widget/LinearLayout;

    .line 37
    iput-object p3, p0, Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;->ideaskyCardView:Lcom/google/android/material/card/MaterialCardView;

    .line 38
    iput-object p4, p0, Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;->ideaskyGlobalCardView:Lcom/google/android/material/card/MaterialCardView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;
    .registers 5

    const v0, 0x7f080085

    .line 69
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_29

    const v0, 0x7f080106

    .line 75
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v2, :cond_29

    const v0, 0x7f080109

    .line 81
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v3, :cond_29

    .line 86
    new-instance v0, Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;

    check-cast p0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;-><init>(Landroid/widget/ScrollView;Landroid/widget/LinearLayout;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/card/MaterialCardView;)V

    return-object v0

    .line 89
    :cond_29
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 90
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 49
    invoke-static {p0, v0, v1}, Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;
    .registers 5

    const v0, 0x7f0b0044

    const/4 v1, 0x0

    .line 55
    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_d

    .line 57
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 59
    :cond_d
    invoke-static {p0}, Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;->bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2

    .line 19
    invoke-virtual {p0}, Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/ScrollView;
    .registers 2

    .line 44
    iget-object v0, p0, Lcom/venter/hopweb/databinding/IdeaskyUploadChooseBinding;->rootView:Landroid/widget/ScrollView;

    return-object v0
.end method
