###### Class textwarrior.android.ClipboardPanel (textwarrior.android.ClipboardPanel)
.class public Ltextwarrior/android/ClipboardPanel;
.super Ljava/lang/Object;
.source "ClipboardPanel.java"


# instance fields
.field private _clipboardPanel:Landroid/widget/PopupWindow;

.field private _context:Landroid/content/Context;

.field protected _textField:Ltextwarrior/android/FreeScrollingTextField;


# direct methods
.method public constructor <init>(Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 6

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Ltextwarrior/android/ClipboardPanel;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    .line 20
    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ltextwarrior/android/ClipboardPanel;->_context:Landroid/content/Context;

    .line 21
    new-instance v0, Landroid/widget/PopupWindow;

    iget-object v1, p1, Ltextwarrior/android/FreeScrollingTextField;->vCopyBored:Ltextwarrior/android/CopyBored;

    invoke-direct {v0, v1}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Ltextwarrior/android/ClipboardPanel;->_clipboardPanel:Landroid/widget/PopupWindow;

    .line 22
    iget-object v1, p0, Ltextwarrior/android/ClipboardPanel;->_context:Landroid/content/Context;

    const/high16 v2, 0x43480000    # 200.0f

    invoke-static {v1, v2}, Ltextwarrior/android/CopyBored;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 23
    iget-object v0, p0, Ltextwarrior/android/ClipboardPanel;->_clipboardPanel:Landroid/widget/PopupWindow;

    iget-object v1, p0, Ltextwarrior/android/ClipboardPanel;->_context:Landroid/content/Context;

    const/high16 v2, 0x42480000    # 50.0f

    invoke-static {v1, v2}, Ltextwarrior/android/CopyBored;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 24
    iget-object v0, p0, Ltextwarrior/android/ClipboardPanel;->_clipboardPanel:Landroid/widget/PopupWindow;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 25
    iget-object v0, p0, Ltextwarrior/android/ClipboardPanel;->_clipboardPanel:Landroid/widget/PopupWindow;

    sget v2, Lcom/venter/codeeditor/R$style;->AnimBottom:I

    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    .line 26
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 27
    iget-object v2, p1, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    sget-object v3, Ltextwarrior/common/ColorScheme$Colorable;->FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {v2, v3}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v1, 0x40800000    # 4.0f

    .line 28
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 29
    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {p1, v1}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 30
    iget-object p1, p0, Ltextwarrior/android/ClipboardPanel;->_clipboardPanel:Landroid/widget/PopupWindow;

    invoke-virtual {p1, v0}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public static dp2px(Landroid/content/Context;F)I
    .registers 2

    .line 48
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method


# virtual methods
.method public getContext()Landroid/content/Context;
    .registers 2

    .line 34
    iget-object v0, p0, Ltextwarrior/android/ClipboardPanel;->_context:Landroid/content/Context;

    return-object v0
.end method

.method public hide()V
    .registers 2

    .line 52
    iget-object v0, p0, Ltextwarrior/android/ClipboardPanel;->_clipboardPanel:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 53
    iget-object v0, p0, Ltextwarrior/android/ClipboardPanel;->_clipboardPanel:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_d
    return-void
.end method

.method public show()V
    .registers 11

    .line 38
    iget-object v0, p0, Ltextwarrior/android/ClipboardPanel;->_clipboardPanel:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 41
    :cond_9
    iget-object v0, p0, Ltextwarrior/android/ClipboardPanel;->_clipboardPanel:Landroid/widget/PopupWindow;

    iget-object v1, p0, Ltextwarrior/android/ClipboardPanel;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    const/16 v2, 0x30

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3, v3}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 43
    iget-object v4, p0, Ltextwarrior/android/ClipboardPanel;->_clipboardPanel:Landroid/widget/PopupWindow;

    iget-object v5, p0, Ltextwarrior/android/ClipboardPanel;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    const/4 v6, 0x0

    .line 44
    invoke-virtual {v5}, Ltextwarrior/android/FreeScrollingTextField;->getCaretY()I

    move-result v0

    iget-object v1, p0, Ltextwarrior/android/ClipboardPanel;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Ltextwarrior/android/ClipboardPanel;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Ltextwarrior/android/ClipboardPanel;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Ltextwarrior/android/ClipboardPanel;->_clipboardPanel:Landroid/widget/PopupWindow;

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->getHeight()I

    move-result v1

    sub-int v7, v0, v1

    iget-object v0, p0, Ltextwarrior/android/ClipboardPanel;->_clipboardPanel:Landroid/widget/PopupWindow;

    .line 45
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v8

    iget-object v0, p0, Ltextwarrior/android/ClipboardPanel;->_clipboardPanel:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->getHeight()I

    move-result v9

    .line 43
    invoke-virtual/range {v4 .. v9}, Landroid/widget/PopupWindow;->update(Landroid/view/View;IIII)V

    return-void
.end method
