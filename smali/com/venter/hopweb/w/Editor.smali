###### Class com.venter.hopweb.w.Editor (com.venter.hopweb.w.Editor)
.class public final Lcom/venter/hopweb/w/Editor;
.super Lcom/venter/codeeditor/CodeEditor;
.source "Editor.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0002\u0010\u000cJ\u0006\u0010\r\u001a\u00020\u000eR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/venter/hopweb/w/Editor;",
        "Lcom/venter/codeeditor/CodeEditor;",
        "code",
        "",
        "mode",
        "Ltextwarrior/common/Language$Type;",
        "context",
        "Landroid/content/Context;",
        "isDark",
        "",
        "onChange",
        "Ltextwarrior/onTextChangeEvent;",
        "(Ljava/lang/String;Ltextwarrior/common/Language$Type;Landroid/content/Context;ZLtextwarrior/onTextChangeEvent;)V",
        "jumpToLine",
        "",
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
.field private final code:Ljava/lang/String;

.field private final isDark:Z

.field private final mode:Ltextwarrior/common/Language$Type;

.field private final onChange:Ltextwarrior/onTextChangeEvent;


# direct methods
.method public static synthetic $r8$lambda$ByPRtAPM-xAgZ1WX8MJu_HIUIR0(Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/Editor;Landroid/content/DialogInterface;I)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/venter/hopweb/w/Editor;->jumpToLine$lambda$2(Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/Editor;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$JX42D1T74ApbFI4KoJbMrJSLff8(Lcom/venter/hopweb/w/Editor;Landroid/content/Context;ZII)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/venter/hopweb/w/Editor;->_init_$lambda$0(Lcom/venter/hopweb/w/Editor;Landroid/content/Context;ZII)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ltextwarrior/common/Language$Type;Landroid/content/Context;ZLtextwarrior/onTextChangeEvent;)V
    .registers 7

    const-string v0, "code"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mode"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onChange"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-direct/range {p0 .. p5}, Lcom/venter/codeeditor/CodeEditor;-><init>(Ljava/lang/String;Ltextwarrior/common/Language$Type;Landroid/content/Context;ZLtextwarrior/onTextChangeEvent;)V

    .line 13
    iput-object p1, p0, Lcom/venter/hopweb/w/Editor;->code:Ljava/lang/String;

    iput-object p2, p0, Lcom/venter/hopweb/w/Editor;->mode:Ltextwarrior/common/Language$Type;

    iput-boolean p4, p0, Lcom/venter/hopweb/w/Editor;->isDark:Z

    .line 14
    iput-object p5, p0, Lcom/venter/hopweb/w/Editor;->onChange:Ltextwarrior/onTextChangeEvent;

    .line 18
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast p1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/Editor;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 21
    new-instance p1, Lcom/venter/hopweb/w/Editor$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p3}, Lcom/venter/hopweb/w/Editor$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/w/Editor;Landroid/content/Context;)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/Editor;->setOnSelectionChangedListener(Ltextwarrior/android/OnSelectionChangedListener;)V

    return-void
.end method

.method private static final _init_$lambda$0(Lcom/venter/hopweb/w/Editor;Landroid/content/Context;ZII)V
    .registers 7

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "$context"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p2, 0x1

    if-ne p3, p4, :cond_41

    .line 24
    sget-object p1, Lcom/venter/hopweb/EditorManager;->toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/Editor;->getCaretRow()I

    move-result p3

    add-int/2addr p3, p2

    .line 25
    invoke-virtual {p0}, Lcom/venter/hopweb/w/Editor;->getCaretPosition()I

    move-result p4

    iget-object v0, p0, Lcom/venter/hopweb/w/Editor;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/Editor;->getCaretRow()I

    move-result p0

    invoke-virtual {v0, p0}, Ltextwarrior/common/DocumentProvider;->getRowOffset(I)I

    move-result p0

    sub-int/2addr p4, p0

    add-int/2addr p4, p2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, ":"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    .line 24
    invoke-virtual {p1, p0}, Landroidx/appcompat/widget/Toolbar;->setSubtitle(Ljava/lang/CharSequence;)V

    goto :goto_72

    .line 29
    :cond_41
    sget-object v0, Lcom/venter/hopweb/EditorManager;->toolbar:Landroidx/appcompat/widget/Toolbar;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    sub-int/2addr p4, p3

    .line 30
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const/4 p4, 0x0

    aput-object p3, v1, p4

    .line 31
    iget-object p3, p0, Lcom/venter/hopweb/w/Editor;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget p4, p0, Lcom/venter/hopweb/w/Editor;->_selectionEdge:I

    invoke-virtual {p3, p4}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result p3

    iget-object p4, p0, Lcom/venter/hopweb/w/Editor;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget p0, p0, Lcom/venter/hopweb/w/Editor;->_selectionAnchor:I

    invoke-virtual {p4, p0}, Ltextwarrior/common/DocumentProvider;->findRowNumber(I)I

    move-result p0

    sub-int/2addr p3, p0

    add-int/2addr p3, p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v1, p2

    const p0, 0x7f100249

    .line 29
    invoke-virtual {p1, p0, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {v0, p0}, Landroidx/appcompat/widget/Toolbar;->setSubtitle(Ljava/lang/CharSequence;)V

    :goto_72
    return-void
.end method

.method private static final jumpToLine$lambda$2(Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/Editor;Landroid/content/DialogInterface;I)V
    .registers 4

    const-string p2, "$numLayout"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "this$0"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "$"

    .line 45
    invoke-virtual {p0, p2}, Lcom/venter/hopweb/w/base/NumLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_19

    .line 46
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/venter/hopweb/w/Editor;->gotoLine(I)V

    :cond_19
    return-void
.end method


# virtual methods
.method public final jumpToLine()V
    .registers 8

    .line 39
    new-instance v6, Lcom/venter/hopweb/w/base/NumLayout;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/Editor;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/venter/hopweb/w/base/NumLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x0

    const v4, 0x7f10016c

    const/4 v5, 0x0

    move-object v0, v6

    .line 40
    invoke-virtual/range {v0 .. v5}, Lcom/venter/hopweb/w/base/NumLayout;->build(ZILjava/lang/String;ILjava/lang/Object;)V

    .line 41
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/Editor;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 42
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f100253

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 43
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    move-object v2, v6

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 44
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    new-instance v2, Lcom/venter/hopweb/w/Editor$$ExternalSyntheticLambda1;

    invoke-direct {v2, v6, p0}, Lcom/venter/hopweb/w/Editor$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/Editor;)V

    const v3, 0x104000a

    invoke-virtual {v1, v3, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 49
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

###### Class com.venter.hopweb.w.Editor$$ExternalSyntheticLambda0 (com.venter.hopweb.w.Editor$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/w/Editor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ltextwarrior/android/OnSelectionChangedListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/w/Editor;

.field public final synthetic f$1:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/w/Editor;Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/w/Editor$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/w/Editor;

    iput-object p2, p0, Lcom/venter/hopweb/w/Editor$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final onSelectionChanged(ZII)V
    .registers 6

    iget-object v0, p0, Lcom/venter/hopweb/w/Editor$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/w/Editor;

    iget-object v1, p0, Lcom/venter/hopweb/w/Editor$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    invoke-static {v0, v1, p1, p2, p3}, Lcom/venter/hopweb/w/Editor;->$r8$lambda$JX42D1T74ApbFI4KoJbMrJSLff8(Lcom/venter/hopweb/w/Editor;Landroid/content/Context;ZII)V

    return-void
.end method

###### Class com.venter.hopweb.w.Editor$$ExternalSyntheticLambda1 (com.venter.hopweb.w.Editor$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/w/Editor$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/w/base/NumLayout;

.field public final synthetic f$1:Lcom/venter/hopweb/w/Editor;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/Editor;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/w/Editor$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/w/base/NumLayout;

    iput-object p2, p0, Lcom/venter/hopweb/w/Editor$$ExternalSyntheticLambda1;->f$1:Lcom/venter/hopweb/w/Editor;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/w/Editor$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/w/base/NumLayout;

    iget-object v1, p0, Lcom/venter/hopweb/w/Editor$$ExternalSyntheticLambda1;->f$1:Lcom/venter/hopweb/w/Editor;

    invoke-static {v0, v1, p1, p2}, Lcom/venter/hopweb/w/Editor;->$r8$lambda$ByPRtAPM-xAgZ1WX8MJu_HIUIR0(Lcom/venter/hopweb/w/base/NumLayout;Lcom/venter/hopweb/w/Editor;Landroid/content/DialogInterface;I)V

    return-void
.end method
