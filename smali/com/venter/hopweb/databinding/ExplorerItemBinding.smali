###### Class com.venter.hopweb.databinding.ExplorerItemBinding (com.venter.hopweb.databinding.ExplorerItemBinding)
.class public final Lcom/venter/hopweb/databinding/ExplorerItemBinding;
.super Ljava/lang/Object;
.source "ExplorerItemBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final fileDateTextView:Landroid/widget/TextView;

.field public final fileNameTextView:Landroid/widget/TextView;

.field public final iconView:Landroid/widget/ImageView;

.field public final root:Landroid/widget/LinearLayout;

.field private final rootView:Landroid/widget/LinearLayout;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;)V
    .registers 6

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/venter/hopweb/databinding/ExplorerItemBinding;->rootView:Landroid/widget/LinearLayout;

    .line 38
    iput-object p2, p0, Lcom/venter/hopweb/databinding/ExplorerItemBinding;->fileDateTextView:Landroid/widget/TextView;

    .line 39
    iput-object p3, p0, Lcom/venter/hopweb/databinding/ExplorerItemBinding;->fileNameTextView:Landroid/widget/TextView;

    .line 40
    iput-object p4, p0, Lcom/venter/hopweb/databinding/ExplorerItemBinding;->iconView:Landroid/widget/ImageView;

    .line 41
    iput-object p5, p0, Lcom/venter/hopweb/databinding/ExplorerItemBinding;->root:Landroid/widget/LinearLayout;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/ExplorerItemBinding;
    .registers 9

    const v0, 0x7f0800d7

    .line 72
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/TextView;

    if-eqz v4, :cond_2f

    const v0, 0x7f0800d8

    .line 78
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/TextView;

    if-eqz v5, :cond_2f

    const v0, 0x7f080103

    .line 84
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/ImageView;

    if-eqz v6, :cond_2f

    .line 89
    move-object v7, p0

    check-cast v7, Landroid/widget/LinearLayout;

    .line 91
    new-instance p0, Lcom/venter/hopweb/databinding/ExplorerItemBinding;

    move-object v2, p0

    move-object v3, v7

    invoke-direct/range {v2 .. v7}, Lcom/venter/hopweb/databinding/ExplorerItemBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;)V

    return-object p0

    .line 94
    :cond_2f
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 95
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/ExplorerItemBinding;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 52
    invoke-static {p0, v0, v1}, Lcom/venter/hopweb/databinding/ExplorerItemBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/ExplorerItemBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/ExplorerItemBinding;
    .registers 5

    const v0, 0x7f0b0039

    const/4 v1, 0x0

    .line 58
    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_d

    .line 60
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 62
    :cond_d
    invoke-static {p0}, Lcom/venter/hopweb/databinding/ExplorerItemBinding;->bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/ExplorerItemBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2

    .line 19
    invoke-virtual {p0}, Lcom/venter/hopweb/databinding/ExplorerItemBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .registers 2

    .line 47
    iget-object v0, p0, Lcom/venter/hopweb/databinding/ExplorerItemBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
