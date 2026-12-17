###### Class com.venter.hopweb.ClubClientActivity (com.venter.hopweb.ClubClientActivity)
.class public final Lcom/venter/hopweb/ClubClientActivity;
.super Lcom/venter/hopweb/BaseActivity;
.source "ClubClientActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u0014J\u0012\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0016J\u001a\u0010\u0011\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u00132\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0015H\u0016R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\u0016"
    }
    d2 = {
        "Lcom/venter/hopweb/ClubClientActivity;",
        "Lcom/venter/hopweb/BaseActivity;",
        "()V",
        "binding",
        "Lcom/venter/hopweb/databinding/ClubClientBinding;",
        "getBinding",
        "()Lcom/venter/hopweb/databinding/ClubClientBinding;",
        "setBinding",
        "(Lcom/venter/hopweb/databinding/ClubClientBinding;)V",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onCreateOptionsMenu",
        "",
        "menu",
        "Landroid/view/Menu;",
        "onKeyDown",
        "keyCode",
        "",
        "event",
        "Landroid/view/KeyEvent;",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field public binding:Lcom/venter/hopweb/databinding/ClubClientBinding;


# direct methods
.method public static synthetic $r8$lambda$0U6zn5OhgfdmnbSZXrjr_3Jidts(Lcom/venter/hopweb/ClubClientActivity;Landroid/view/MenuItem;)Z
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/ClubClientActivity;->onCreateOptionsMenu$lambda$0(Lcom/venter/hopweb/ClubClientActivity;Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Lcom/venter/hopweb/BaseActivity;-><init>()V

    return-void
.end method

.method private static final onCreateOptionsMenu$lambda$0(Lcom/venter/hopweb/ClubClientActivity;Landroid/view/MenuItem;)Z
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    invoke-virtual {p0}, Lcom/venter/hopweb/ClubClientActivity;->finish()V

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final getBinding()Lcom/venter/hopweb/databinding/ClubClientBinding;
    .registers 2

    .line 22
    iget-object v0, p0, Lcom/venter/hopweb/ClubClientActivity;->binding:Lcom/venter/hopweb/databinding/ClubClientBinding;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "binding"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 24
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 25
    invoke-virtual {p0}, Lcom/venter/hopweb/ClubClientActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {p1}, Lcom/venter/hopweb/databinding/ClubClientBinding;->inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/ClubClientBinding;

    move-result-object p1

    const-string v0, "inflate(layoutInflater)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/ClubClientActivity;->setBinding(Lcom/venter/hopweb/databinding/ClubClientBinding;)V

    .line 26
    invoke-virtual {p0}, Lcom/venter/hopweb/ClubClientActivity;->getBinding()Lcom/venter/hopweb/databinding/ClubClientBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/venter/hopweb/databinding/ClubClientBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/ClubClientActivity;->setContentView(Landroid/view/View;)V

    .line 28
    invoke-virtual {p0}, Lcom/venter/hopweb/ClubClientActivity;->getBinding()Lcom/venter/hopweb/databinding/ClubClientBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/ClubClientBinding;->toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/ClubClientActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 30
    invoke-virtual {p0}, Lcom/venter/hopweb/ClubClientActivity;->getBinding()Lcom/venter/hopweb/databinding/ClubClientBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/ClubClientBinding;->clientWebView:Lcom/venter/club/client/ClientWebView;

    new-instance v0, Lcom/venter/hopweb/ClubClientActivity$onCreate$1;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/ClubClientActivity$onCreate$1;-><init>(Lcom/venter/hopweb/ClubClientActivity;)V

    check-cast v0, Landroid/webkit/WebViewClient;

    invoke-virtual {p1, v0}, Lcom/venter/club/client/ClientWebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 48
    move-object p1, p0

    check-cast p1, Landroid/content/Context;

    invoke-static {p1}, Lcom/venter/hopweb/u/Vers;->getClubIDFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_50

    .line 50
    invoke-virtual {p0}, Lcom/venter/hopweb/ClubClientActivity;->getBinding()Lcom/venter/hopweb/databinding/ClubClientBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/ClubClientBinding;->clientWebView:Lcom/venter/club/client/ClientWebView;

    invoke-virtual {p1}, Lcom/venter/club/client/ClientWebView;->openClubCenter()V

    goto :goto_59

    .line 54
    :cond_50
    invoke-virtual {p0}, Lcom/venter/hopweb/ClubClientActivity;->getBinding()Lcom/venter/hopweb/databinding/ClubClientBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/ClubClientBinding;->clientWebView:Lcom/venter/club/client/ClientWebView;

    invoke-virtual {p1}, Lcom/venter/club/client/ClientWebView;->openLogin()V

    :goto_59
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 6

    .line 66
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v0, 0x0

    const v1, 0x7f1000ba

    invoke-interface {p1, v0, v0, v0, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v0

    .line 67
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const v2, 0x7f070095

    invoke-static {v1, v2}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 68
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    const v3, 0x7f05001c

    .line 69
    invoke-static {v1, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 70
    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    const/4 v1, 0x1

    .line 71
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setShowAsAction(I)V

    .line 72
    new-instance v1, Lcom/venter/hopweb/ClubClientActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/ClubClientActivity$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/ClubClientActivity;)V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 76
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 4

    const/4 v0, 0x4

    if-ne p1, v0, :cond_5

    const/4 p1, 0x1

    return p1

    .line 62
    :cond_5
    invoke-super {p0, p1, p2}, Lcom/venter/hopweb/BaseActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final setBinding(Lcom/venter/hopweb/databinding/ClubClientBinding;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    iput-object p1, p0, Lcom/venter/hopweb/ClubClientActivity;->binding:Lcom/venter/hopweb/databinding/ClubClientBinding;

    return-void
.end method

###### Class com.venter.hopweb.ClubClientActivity.AnonymousClass1 (com.venter.hopweb.ClubClientActivity$onCreate$1)
.class public final Lcom/venter/hopweb/ClubClientActivity$onCreate$1;
.super Landroid/webkit/WebViewClient;
.source "ClubClientActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/ClubClientActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00001\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016J&\u0010\u0008\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0008\u0010\t\u001a\u0004\u0018\u00010\nH\u0016J\u001c\u0010\u000b\u001a\u00020\u000c2\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0016\u00a8\u0006\u000f"
    }
    d2 = {
        "com/venter/hopweb/ClubClientActivity$onCreate$1",
        "Landroid/webkit/WebViewClient;",
        "onPageFinished",
        "",
        "view",
        "Landroid/webkit/WebView;",
        "url",
        "",
        "onPageStarted",
        "favicon",
        "Landroid/graphics/Bitmap;",
        "shouldOverrideUrlLoading",
        "",
        "request",
        "Landroid/webkit/WebResourceRequest;",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/ClubClientActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/ClubClientActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/hopweb/ClubClientActivity$onCreate$1;->this$0:Lcom/venter/hopweb/ClubClientActivity;

    .line 30
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 3

    .line 37
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 38
    iget-object p1, p0, Lcom/venter/hopweb/ClubClientActivity$onCreate$1;->this$0:Lcom/venter/hopweb/ClubClientActivity;

    invoke-virtual {p1}, Lcom/venter/hopweb/ClubClientActivity;->getBinding()Lcom/venter/hopweb/databinding/ClubClientBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/ClubClientBinding;->progressLayout:Landroid/widget/LinearLayout;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .registers 4

    .line 32
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 33
    iget-object p1, p0, Lcom/venter/hopweb/ClubClientActivity$onCreate$1;->this$0:Lcom/venter/hopweb/ClubClientActivity;

    invoke-virtual {p1}, Lcom/venter/hopweb/ClubClientActivity;->getBinding()Lcom/venter/hopweb/databinding/ClubClientBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/ClubClientBinding;->progressLayout:Landroid/widget/LinearLayout;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

###### Class com.venter.hopweb.ClubClientActivity$$ExternalSyntheticLambda0 (com.venter.hopweb.ClubClientActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/ClubClientActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/ClubClientActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/ClubClientActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ClubClientActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ClubClientActivity;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/ClubClientActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ClubClientActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/ClubClientActivity;->$r8$lambda$0U6zn5OhgfdmnbSZXrjr_3Jidts(Lcom/venter/hopweb/ClubClientActivity;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
