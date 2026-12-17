###### Class com.venter.codeeditor.CodeEditor (com.venter.codeeditor.CodeEditor)
.class public Lcom/venter/codeeditor/CodeEditor;
.super Ltextwarrior/TextEditor;
.source "CodeEditor.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u0017\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0002\u0010\u000cJ\u000e\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\t\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/venter/codeeditor/CodeEditor;",
        "Ltextwarrior/TextEditor;",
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
        "moveCursor",
        "",
        "directionLeft",
        "VenterCodeEditor_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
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

    if-eqz p4, :cond_19

    .line 14
    sget-object p4, Ltextwarrior/TextEditor$Themes;->DARK:Ltextwarrior/TextEditor$Themes;

    goto :goto_1b

    :cond_19
    sget-object p4, Ltextwarrior/TextEditor$Themes;->LIGHT:Ltextwarrior/TextEditor$Themes;

    :goto_1b
    invoke-direct {p0, p3, p2, p4}, Ltextwarrior/TextEditor;-><init>(Landroid/content/Context;Ltextwarrior/common/Language$Type;Ltextwarrior/TextEditor$Themes;)V

    .line 17
    invoke-virtual {p0, p1}, Lcom/venter/codeeditor/CodeEditor;->setText(Ljava/lang/String;)V

    .line 18
    invoke-virtual {p0, p5}, Lcom/venter/codeeditor/CodeEditor;->setEvent(Ltextwarrior/onTextChangeEvent;)V

    return-void
.end method


# virtual methods
.method public final moveCursor(Z)V
    .registers 3

    .line 23
    iget v0, p0, Lcom/venter/codeeditor/CodeEditor;->_caretPosition:I

    if-eqz p1, :cond_6

    const/4 p1, -0x1

    goto :goto_7

    :cond_6
    const/4 p1, 0x1

    :goto_7
    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/venter/codeeditor/CodeEditor;->moveCaret(I)V

    return-void
.end method
