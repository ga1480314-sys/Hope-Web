###### Class com.venter.hopweb.ImageActivity (com.venter.hopweb.ImageActivity)
.class public Lcom/venter/hopweb/ImageActivity;
.super Lcom/venter/hopweb/BaseActivity;
.source "ImageActivity.java"


# instance fields
.field isDark:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 16
    invoke-direct {p0}, Lcom/venter/hopweb/BaseActivity;-><init>()V

    const/4 v0, 0x1

    .line 18
    iput-boolean v0, p0, Lcom/venter/hopweb/ImageActivity;->isDark:Z

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 8

    .line 23
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 24
    invoke-virtual {p0}, Lcom/venter/hopweb/ImageActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "file"

    .line 25
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 26
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, -0x1000000

    .line 27
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v1, 0x11

    .line 28
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 29
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v2, 0x7f100144

    .line 30
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    const/4 v2, -0x1

    .line 31
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 32
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 33
    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    .line 34
    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    .line 33
    invoke-static {v1, v3, v4, v5, v2}, Lcom/venter/hopweb/u/Utils;->setMargin(Landroid/view/View;IIII)V

    const/16 v2, 0x8

    .line 35
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 36
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 39
    :try_start_4d
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 40
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result v3

    const/high16 v4, 0x6400000

    if-ge v3, v4, :cond_60

    .line 42
    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 43
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_6a

    .line 41
    :cond_60
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    throw p1
    :try_end_66
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_66} :catch_66

    :catch_66
    const/4 p1, 0x0

    .line 47
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 50
    :goto_6a
    new-instance p1, Lcom/venter/hopweb/ImageActivity$1;

    invoke-direct {p1, p0, v0, v1}, Lcom/venter/hopweb/ImageActivity$1;-><init>(Lcom/venter/hopweb/ImageActivity;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/ImageActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.ImageActivity.AnonymousClass1 (com.venter.hopweb.ImageActivity$1)
.class Lcom/venter/hopweb/ImageActivity$1;
.super Ljava/lang/Object;
.source "ImageActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/ImageActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/ImageActivity;

.field final synthetic val$ly:Landroid/widget/LinearLayout;

.field final synthetic val$textView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/ImageActivity;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 50
    iput-object p1, p0, Lcom/venter/hopweb/ImageActivity$1;->this$0:Lcom/venter/hopweb/ImageActivity;

    iput-object p2, p0, Lcom/venter/hopweb/ImageActivity$1;->val$ly:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/venter/hopweb/ImageActivity$1;->val$textView:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 55
    iget-object p1, p0, Lcom/venter/hopweb/ImageActivity$1;->this$0:Lcom/venter/hopweb/ImageActivity;

    iget-boolean p1, p1, Lcom/venter/hopweb/ImageActivity;->isDark:Z

    const/4 v0, -0x1

    const/high16 v1, -0x1000000

    if-eqz p1, :cond_19

    .line 57
    iget-object p1, p0, Lcom/venter/hopweb/ImageActivity$1;->val$ly:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 58
    iget-object p1, p0, Lcom/venter/hopweb/ImageActivity$1;->val$textView:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 59
    iget-object p1, p0, Lcom/venter/hopweb/ImageActivity$1;->this$0:Lcom/venter/hopweb/ImageActivity;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/venter/hopweb/ImageActivity;->isDark:Z

    goto :goto_28

    .line 63
    :cond_19
    iget-object p1, p0, Lcom/venter/hopweb/ImageActivity$1;->val$ly:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 64
    iget-object p1, p0, Lcom/venter/hopweb/ImageActivity$1;->val$textView:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 65
    iget-object p1, p0, Lcom/venter/hopweb/ImageActivity$1;->this$0:Lcom/venter/hopweb/ImageActivity;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/venter/hopweb/ImageActivity;->isDark:Z

    :goto_28
    return-void
.end method
