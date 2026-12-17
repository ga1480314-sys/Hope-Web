###### Class com.venter.hopweb.databinding.IdeaSkyUploadFinishBinding (com.venter.hopweb.databinding.IdeaSkyUploadFinishBinding)
.class public final Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;
.super Ljava/lang/Object;
.source "IdeaSkyUploadFinishBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final containerLayout:Landroid/widget/LinearLayout;

.field public final ivOk:Landroid/widget/ImageView;

.field private final rootView:Landroid/widget/ScrollView;


# direct methods
.method private constructor <init>(Landroid/widget/ScrollView;Landroid/widget/LinearLayout;Landroid/widget/ImageView;)V
    .registers 4

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;->rootView:Landroid/widget/ScrollView;

    .line 32
    iput-object p2, p0, Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;->containerLayout:Landroid/widget/LinearLayout;

    .line 33
    iput-object p3, p0, Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;->ivOk:Landroid/widget/ImageView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;
    .registers 4

    const v0, 0x7f080085

    .line 64
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1e

    const v0, 0x7f08011f

    .line 70
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    if-eqz v2, :cond_1e

    .line 75
    new-instance v0, Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;

    check-cast p0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0, v1, v2}, Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;-><init>(Landroid/widget/ScrollView;Landroid/widget/LinearLayout;Landroid/widget/ImageView;)V

    return-object v0

    .line 77
    :cond_1e
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 78
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 44
    invoke-static {p0, v0, v1}, Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;
    .registers 5

    const v0, 0x7f0b0041

    const/4 v1, 0x0

    .line 50
    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_d

    .line 52
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 54
    :cond_d
    invoke-static {p0}, Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;->bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2

    .line 19
    invoke-virtual {p0}, Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/ScrollView;
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/venter/hopweb/databinding/IdeaSkyUploadFinishBinding;->rootView:Landroid/widget/ScrollView;

    return-object v0
.end method
