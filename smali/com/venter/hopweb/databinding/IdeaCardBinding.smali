###### Class com.venter.hopweb.databinding.IdeaCardBinding (com.venter.hopweb.databinding.IdeaCardBinding)
.class public final Lcom/venter/hopweb/databinding/IdeaCardBinding;
.super Ljava/lang/Object;
.source "IdeaCardBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final descriptionTextView:Landroid/widget/TextView;

.field public final downloadLayout:Landroid/widget/LinearLayout;

.field public final downloadTextView:Landroid/widget/TextView;

.field public final imageView:Landroid/widget/ImageView;

.field public final infLayout:Landroid/widget/LinearLayout;

.field public final loadingLayout:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final titleTextView:Landroid/widget/TextView;

.field public final view:Landroid/view/View;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/view/View;)V
    .registers 10

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/venter/hopweb/databinding/IdeaCardBinding;->rootView:Landroid/widget/LinearLayout;

    .line 52
    iput-object p2, p0, Lcom/venter/hopweb/databinding/IdeaCardBinding;->descriptionTextView:Landroid/widget/TextView;

    .line 53
    iput-object p3, p0, Lcom/venter/hopweb/databinding/IdeaCardBinding;->downloadLayout:Landroid/widget/LinearLayout;

    .line 54
    iput-object p4, p0, Lcom/venter/hopweb/databinding/IdeaCardBinding;->downloadTextView:Landroid/widget/TextView;

    .line 55
    iput-object p5, p0, Lcom/venter/hopweb/databinding/IdeaCardBinding;->imageView:Landroid/widget/ImageView;

    .line 56
    iput-object p6, p0, Lcom/venter/hopweb/databinding/IdeaCardBinding;->infLayout:Landroid/widget/LinearLayout;

    .line 57
    iput-object p7, p0, Lcom/venter/hopweb/databinding/IdeaCardBinding;->loadingLayout:Landroid/widget/LinearLayout;

    .line 58
    iput-object p8, p0, Lcom/venter/hopweb/databinding/IdeaCardBinding;->titleTextView:Landroid/widget/TextView;

    .line 59
    iput-object p9, p0, Lcom/venter/hopweb/databinding/IdeaCardBinding;->view:Landroid/view/View;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/IdeaCardBinding;
    .registers 13

    const v0, 0x7f08009f

    .line 90
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/TextView;

    if-eqz v4, :cond_67

    const v0, 0x7f0800ae

    .line 96
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_67

    const v0, 0x7f0800b0

    .line 102
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/TextView;

    if-eqz v6, :cond_67

    const v0, 0x7f080111

    .line 108
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/ImageView;

    if-eqz v7, :cond_67

    const v0, 0x7f080116

    .line 114
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/widget/LinearLayout;

    if-eqz v8, :cond_67

    const v0, 0x7f08012f

    .line 120
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/LinearLayout;

    if-eqz v9, :cond_67

    const v0, 0x7f080239

    .line 126
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Landroid/widget/TextView;

    if-eqz v10, :cond_67

    const v0, 0x7f080252

    .line 132
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v11

    if-eqz v11, :cond_67

    .line 137
    new-instance v0, Lcom/venter/hopweb/databinding/IdeaCardBinding;

    move-object v3, p0

    check-cast v3, Landroid/widget/LinearLayout;

    move-object v2, v0

    invoke-direct/range {v2 .. v11}, Lcom/venter/hopweb/databinding/IdeaCardBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/view/View;)V

    return-object v0

    .line 140
    :cond_67
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 141
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/IdeaCardBinding;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 70
    invoke-static {p0, v0, v1}, Lcom/venter/hopweb/databinding/IdeaCardBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/IdeaCardBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/IdeaCardBinding;
    .registers 5

    const v0, 0x7f0b003b

    const/4 v1, 0x0

    .line 76
    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_d

    .line 78
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 80
    :cond_d
    invoke-static {p0}, Lcom/venter/hopweb/databinding/IdeaCardBinding;->bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/IdeaCardBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2

    .line 19
    invoke-virtual {p0}, Lcom/venter/hopweb/databinding/IdeaCardBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .registers 2

    .line 65
    iget-object v0, p0, Lcom/venter/hopweb/databinding/IdeaCardBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
