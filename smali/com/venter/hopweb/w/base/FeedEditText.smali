###### Class com.venter.hopweb.w.base.FeedEditText (com.venter.hopweb.w.base.FeedEditText)
.class public final Lcom/venter/hopweb/w/base/FeedEditText;
.super Lcom/venter/hopweb/w/base/FeedCup;
.source "FeedEditText.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0018\u00002\u00020\u0001B\u0017\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tR\u001a\u0010\n\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/venter/hopweb/w/base/FeedEditText;",
        "Lcom/venter/hopweb/w/base/FeedCup;",
        "context",
        "Landroid/content/Context;",
        "titleId",
        "",
        "(Landroid/content/Context;I)V",
        "title",
        "",
        "(Landroid/content/Context;Ljava/lang/String;)V",
        "editText",
        "Landroid/widget/EditText;",
        "getEditText",
        "()Landroid/widget/EditText;",
        "setEditText",
        "(Landroid/widget/EditText;)V",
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
.field private editText:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "context.getString(titleId)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/w/base/FeedEditText;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "title"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0, p1}, Lcom/venter/hopweb/w/base/FeedCup;-><init>(Landroid/content/Context;)V

    .line 13
    new-instance v0, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-direct {v0, p1}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    const/4 v1, 0x0

    .line 14
    invoke-virtual {v0, p1, p2, p1, v1}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 15
    iget-object p1, v0, Lcom/venter/hopweb/w/base/TextLayout;->Acet:Landroid/widget/EditText;

    const-string p2, "textLayout.Acet"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/venter/hopweb/w/base/FeedEditText;->editText:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final getEditText()Landroid/widget/EditText;
    .registers 2

    .line 7
    iget-object v0, p0, Lcom/venter/hopweb/w/base/FeedEditText;->editText:Landroid/widget/EditText;

    return-object v0
.end method

.method public final setEditText(Landroid/widget/EditText;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    iput-object p1, p0, Lcom/venter/hopweb/w/base/FeedEditText;->editText:Landroid/widget/EditText;

    return-void
.end method
