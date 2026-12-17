###### Class com.venter.hopweb.databinding.PolicyBinding (com.venter.hopweb.databinding.PolicyBinding)
.class public final Lcom/venter/hopweb/databinding/PolicyBinding;
.super Ljava/lang/Object;
.source "PolicyBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final ivNo:Landroid/widget/ImageView;

.field public final ivOk:Landroid/widget/ImageView;

.field public final ppBtn:Landroid/widget/Button;

.field private final rootView:Landroid/widget/ScrollView;

.field public final text:Landroid/widget/TextView;

.field public final title:Landroid/widget/TextView;

.field public final usBtn:Landroid/widget/Button;


# direct methods
.method private constructor <init>(Landroid/widget/ScrollView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/Button;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/Button;)V
    .registers 8

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/venter/hopweb/databinding/PolicyBinding;->rootView:Landroid/widget/ScrollView;

    .line 46
    iput-object p2, p0, Lcom/venter/hopweb/databinding/PolicyBinding;->ivNo:Landroid/widget/ImageView;

    .line 47
    iput-object p3, p0, Lcom/venter/hopweb/databinding/PolicyBinding;->ivOk:Landroid/widget/ImageView;

    .line 48
    iput-object p4, p0, Lcom/venter/hopweb/databinding/PolicyBinding;->ppBtn:Landroid/widget/Button;

    .line 49
    iput-object p5, p0, Lcom/venter/hopweb/databinding/PolicyBinding;->text:Landroid/widget/TextView;

    .line 50
    iput-object p6, p0, Lcom/venter/hopweb/databinding/PolicyBinding;->title:Landroid/widget/TextView;

    .line 51
    iput-object p7, p0, Lcom/venter/hopweb/databinding/PolicyBinding;->usBtn:Landroid/widget/Button;

    return-void
.end method

.method public static bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/PolicyBinding;
    .registers 11

    const v0, 0x7f08011e

    .line 82
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/widget/ImageView;

    if-eqz v4, :cond_52

    const v0, 0x7f08011f

    .line 88
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/widget/ImageView;

    if-eqz v5, :cond_52

    const v0, 0x7f08019b

    .line 94
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/Button;

    if-eqz v6, :cond_52

    const v0, 0x7f080220

    .line 100
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/TextView;

    if-eqz v7, :cond_52

    const v0, 0x7f080235

    .line 106
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/widget/TextView;

    if-eqz v8, :cond_52

    const v0, 0x7f08024f

    .line 112
    invoke-static {p0, v0}, Landroidx/viewbinding/ViewBindings;->findChildViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/Button;

    if-eqz v9, :cond_52

    .line 117
    new-instance v0, Lcom/venter/hopweb/databinding/PolicyBinding;

    move-object v3, p0

    check-cast v3, Landroid/widget/ScrollView;

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lcom/venter/hopweb/databinding/PolicyBinding;-><init>(Landroid/widget/ScrollView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/Button;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/Button;)V

    return-object v0

    .line 119
    :cond_52
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 120
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/PolicyBinding;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 62
    invoke-static {p0, v0, v1}, Lcom/venter/hopweb/databinding/PolicyBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/PolicyBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/venter/hopweb/databinding/PolicyBinding;
    .registers 5

    const v0, 0x7f0b0081

    const/4 v1, 0x0

    .line 68
    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_d

    .line 70
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 72
    :cond_d
    invoke-static {p0}, Lcom/venter/hopweb/databinding/PolicyBinding;->bind(Landroid/view/View;)Lcom/venter/hopweb/databinding/PolicyBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2

    .line 20
    invoke-virtual {p0}, Lcom/venter/hopweb/databinding/PolicyBinding;->getRoot()Landroid/widget/ScrollView;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/ScrollView;
    .registers 2

    .line 57
    iget-object v0, p0, Lcom/venter/hopweb/databinding/PolicyBinding;->rootView:Landroid/widget/ScrollView;

    return-object v0
.end method
