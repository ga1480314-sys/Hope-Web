###### Class textwarrior.android.YoyoNavigationMethod (textwarrior.android.YoyoNavigationMethod)
.class public Ltextwarrior/android/YoyoNavigationMethod;
.super Ltextwarrior/android/TouchNavigationMethod;
.source "YoyoNavigationMethod.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltextwarrior/android/YoyoNavigationMethod$Yoyo;
    }
.end annotation


# instance fields
.field private _isCaretHandleTouched:Z

.field private _isEndHandleTouched:Z

.field private _isShowYoyoCaret:Z

.field private _isStartHandleTouched:Z

.field private final _yoyoCaret:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

.field private final _yoyoEnd:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

.field private _yoyoSize:I

.field private final _yoyoStart:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;


# direct methods
.method static bridge synthetic -$$Nest$fget_yoyoSize(Ltextwarrior/android/YoyoNavigationMethod;)I
    .registers 1

    iget p0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoSize:I

    return p0
.end method

.method public constructor <init>(Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 6

    .line 37
    invoke-direct {p0, p1}, Ltextwarrior/android/TouchNavigationMethod;-><init>(Ltextwarrior/android/FreeScrollingTextField;)V

    const/4 v0, 0x0

    .line 29
    iput-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isStartHandleTouched:Z

    .line 30
    iput-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isEndHandleTouched:Z

    .line 31
    iput-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isCaretHandleTouched:Z

    .line 32
    iput-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isShowYoyoCaret:Z

    .line 38
    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    .line 39
    sget v0, Ltextwarrior/android/FreeScrollingTextField;->BASE_TEXT_SIZE_PIXELS:I

    int-to-double v0, v0

    const-wide/high16 v2, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v0, v2

    double-to-float v0, v0

    const/4 v1, 0x2

    invoke-static {v1, v0, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoSize:I

    .line 40
    new-instance p1, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-direct {p1, p0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;-><init>(Ltextwarrior/android/YoyoNavigationMethod;)V

    iput-object p1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoCaret:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    .line 41
    new-instance p1, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-direct {p1, p0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;-><init>(Ltextwarrior/android/YoyoNavigationMethod;)V

    iput-object p1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoStart:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    .line 42
    new-instance p1, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-direct {p1, p0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;-><init>(Ltextwarrior/android/YoyoNavigationMethod;)V

    iput-object p1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoEnd:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    return-void
.end method

.method private moveHandle(Ltextwarrior/android/YoyoNavigationMethod$Yoyo;Landroid/view/MotionEvent;)V
    .registers 5

    .line 132
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {p1, v0, p2}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->findNearestChar(II)Landroid/util/Pair;

    move-result-object p2

    .line 133
    iget-object p2, p2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-ltz p2, :cond_38

    .line 136
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0, p2}, Ltextwarrior/android/FreeScrollingTextField;->moveCaret(I)V

    .line 138
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0, p2}, Ltextwarrior/android/FreeScrollingTextField;->getBoundingBox(I)Landroid/graphics/Rect;

    move-result-object p2

    .line 139
    iget v0, p2, Landroid/graphics/Rect;->left:I

    iget-object v1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    .line 140
    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    iget-object v1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingTop()I

    move-result v1

    add-int/2addr p2, v1

    .line 142
    invoke-virtual {p1, v0, p2}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->attachYoyo(II)V

    :cond_38
    return-void
.end method


# virtual methods
.method public getCaretBloat()Landroid/graphics/Rect;
    .registers 2

    .line 243
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoCaret:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    iget-object v0, v0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->HANDLE_BLOAT:Landroid/graphics/Rect;

    return-object v0
.end method

.method public onColorSchemeChanged(Ltextwarrior/common/ColorScheme;)V
    .registers 4

    .line 249
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoCaret:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->CARET_BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {p1, v1}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result p1

    invoke-virtual {v0, p1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->setHandleColor(I)V

    return-void
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 165
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    iget-object v1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v1

    add-int/2addr v0, v1

    .line 166
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v2}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v2

    add-int/2addr v1, v2

    .line 169
    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoCaret:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v2, v0, v1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->isInHandle(II)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_27

    .line 170
    iget-object p1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1, v3}, Ltextwarrior/android/FreeScrollingTextField;->selectText(Z)V

    return v3

    .line 173
    :cond_27
    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoStart:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v2, v0, v1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->isInHandle(II)Z

    move-result v0

    if-eqz v0, :cond_30

    return v3

    .line 177
    :cond_30
    invoke-super {p0, p1}, Ltextwarrior/android/TouchNavigationMethod;->onDoubleTap(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 47
    invoke-super {p0, p1}, Ltextwarrior/android/TouchNavigationMethod;->onDown(Landroid/view/MotionEvent;)Z

    .line 48
    iget-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isCaretTouched:Z

    const/4 v1, 0x1

    if-nez v0, :cond_6e

    .line 49
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v2}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v2

    add-int/2addr v0, v2

    .line 50
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v2}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v2

    add-int/2addr p1, v2

    .line 51
    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoCaret:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v2, v0, p1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->isInHandle(II)Z

    move-result v2

    iput-boolean v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isCaretHandleTouched:Z

    .line 52
    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoStart:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v2, v0, p1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->isInHandle(II)Z

    move-result v2

    iput-boolean v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isStartHandleTouched:Z

    .line 53
    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoEnd:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v2, v0, p1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->isInHandle(II)Z

    move-result v2

    iput-boolean v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isEndHandleTouched:Z

    .line 55
    iget-boolean v3, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isCaretHandleTouched:Z

    if-eqz v3, :cond_49

    .line 56
    iput-boolean v1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isShowYoyoCaret:Z

    .line 57
    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoCaret:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v2, v0, p1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->setInitialTouch(II)V

    .line 58
    iget-object p1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoCaret:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {p1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->invalidateHandle()V

    goto :goto_6e

    .line 60
    :cond_49
    iget-boolean v3, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isStartHandleTouched:Z

    if-eqz v3, :cond_5d

    .line 61
    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoStart:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v2, v0, p1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->setInitialTouch(II)V

    .line 62
    iget-object p1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->focusSelectionStart()V

    .line 63
    iget-object p1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoStart:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {p1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->invalidateHandle()V

    goto :goto_6e

    :cond_5d
    if-eqz v2, :cond_6e

    .line 66
    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoEnd:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v2, v0, p1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->setInitialTouch(II)V

    .line 67
    iget-object p1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->focusSelectionEnd()V

    .line 68
    iget-object p1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoEnd:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {p1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->invalidateHandle()V

    :cond_6e
    :goto_6e
    return v1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 6

    .line 193
    iget-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isCaretHandleTouched:Z

    if-nez v0, :cond_12

    iget-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isStartHandleTouched:Z

    if-nez v0, :cond_12

    iget-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isEndHandleTouched:Z

    if-eqz v0, :cond_d

    goto :goto_12

    .line 198
    :cond_d
    invoke-super {p0, p1, p2, p3, p4}, Ltextwarrior/android/TouchNavigationMethod;->onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z

    move-result p1

    return p1

    .line 194
    :cond_12
    :goto_12
    invoke-virtual {p0, p2}, Ltextwarrior/android/YoyoNavigationMethod;->onUp(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .registers 2

    .line 184
    invoke-virtual {p0, p1}, Ltextwarrior/android/YoyoNavigationMethod;->onDoubleTap(Landroid/view/MotionEvent;)Z

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 7

    .line 91
    iget-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isCaretHandleTouched:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_19

    .line 93
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    if-ne p1, v1, :cond_11

    .line 94
    invoke-virtual {p0, p2}, Ltextwarrior/android/YoyoNavigationMethod;->onUp(Landroid/view/MotionEvent;)Z

    goto :goto_18

    .line 97
    :cond_11
    iput-boolean v1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isShowYoyoCaret:Z

    .line 98
    iget-object p1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoCaret:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-direct {p0, p1, p2}, Ltextwarrior/android/YoyoNavigationMethod;->moveHandle(Ltextwarrior/android/YoyoNavigationMethod$Yoyo;Landroid/view/MotionEvent;)V

    :goto_18
    return v1

    .line 103
    :cond_19
    iget-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isStartHandleTouched:Z

    if-eqz v0, :cond_2f

    .line 105
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    if-ne p1, v1, :cond_29

    .line 106
    invoke-virtual {p0, p2}, Ltextwarrior/android/YoyoNavigationMethod;->onUp(Landroid/view/MotionEvent;)Z

    goto :goto_2e

    .line 109
    :cond_29
    iget-object p1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoStart:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-direct {p0, p1, p2}, Ltextwarrior/android/YoyoNavigationMethod;->moveHandle(Ltextwarrior/android/YoyoNavigationMethod$Yoyo;Landroid/view/MotionEvent;)V

    :goto_2e
    return v1

    .line 114
    :cond_2f
    iget-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isEndHandleTouched:Z

    if-eqz v0, :cond_45

    .line 116
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    if-ne p1, v1, :cond_3f

    .line 117
    invoke-virtual {p0, p2}, Ltextwarrior/android/YoyoNavigationMethod;->onUp(Landroid/view/MotionEvent;)Z

    goto :goto_44

    .line 120
    :cond_3f
    iget-object p1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoEnd:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-direct {p0, p1, p2}, Ltextwarrior/android/YoyoNavigationMethod;->moveHandle(Ltextwarrior/android/YoyoNavigationMethod$Yoyo;Landroid/view/MotionEvent;)V

    :goto_44
    return v1

    .line 126
    :cond_45
    invoke-super {p0, p1, p2, p3, p4}, Ltextwarrior/android/TouchNavigationMethod;->onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z

    move-result p1

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 150
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    iget-object v1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v1

    add-int/2addr v0, v1

    .line 151
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v2}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v2

    add-int/2addr v1, v2

    .line 154
    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoCaret:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v2, v0, v1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->isInHandle(II)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_39

    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoStart:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v2, v0, v1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->isInHandle(II)Z

    move-result v2

    if-nez v2, :cond_39

    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoEnd:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v2, v0, v1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->isInHandle(II)Z

    move-result v0

    if-eqz v0, :cond_32

    goto :goto_39

    .line 158
    :cond_32
    iput-boolean v3, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isShowYoyoCaret:Z

    .line 159
    invoke-super {p0, p1}, Ltextwarrior/android/TouchNavigationMethod;->onSingleTapUp(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_39
    :goto_39
    return v3
.end method

.method public onTextDrawComplete(Landroid/graphics/Canvas;)V
    .registers 5

    .line 204
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->isSelectText2()Z

    move-result v0

    if-nez v0, :cond_4d

    .line 205
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoCaret:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->show()V

    .line 206
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoStart:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->hide()V

    .line 207
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoEnd:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->hide()V

    .line 209
    iget-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isCaretHandleTouched:Z

    if-nez v0, :cond_3e

    .line 210
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getCaretPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField;->getBoundingBox(I)Landroid/graphics/Rect;

    move-result-object v0

    .line 211
    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v2}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    .line 212
    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v2}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingTop()I

    move-result v2

    add-int/2addr v0, v2

    .line 213
    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoCaret:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v2, v1, v0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->setRestingCoord(II)V

    .line 215
    :cond_3e
    iget-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isShowYoyoCaret:Z

    if-eqz v0, :cond_49

    .line 216
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoCaret:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    iget-boolean v1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isCaretHandleTouched:Z

    invoke-virtual {v0, p1, v1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->draw(Landroid/graphics/Canvas;Z)V

    :cond_49
    const/4 p1, 0x0

    .line 217
    iput-boolean p1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isShowYoyoCaret:Z

    goto :goto_b8

    .line 220
    :cond_4d
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoCaret:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->hide()V

    .line 221
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoStart:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->show()V

    .line 222
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoEnd:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->show()V

    .line 224
    iget-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isStartHandleTouched:Z

    if-eqz v0, :cond_64

    iget-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isEndHandleTouched:Z

    if-nez v0, :cond_aa

    .line 225
    :cond_64
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getSelectionStart()I

    move-result v1

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField;->getBoundingBox(I)Landroid/graphics/Rect;

    move-result-object v0

    .line 226
    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v2}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    .line 227
    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v2}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingTop()I

    move-result v2

    add-int/2addr v0, v2

    .line 228
    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoStart:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v2, v1, v0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->setRestingCoord(II)V

    .line 230
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getSelectionEnd()I

    move-result v1

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField;->getBoundingBox(I)Landroid/graphics/Rect;

    move-result-object v0

    .line 231
    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v2}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingLeft()I

    move-result v2

    add-int/2addr v1, v2

    .line 232
    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v2}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingTop()I

    move-result v2

    add-int/2addr v0, v2

    .line 233
    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoEnd:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v2, v1, v0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->setRestingCoord(II)V

    .line 236
    :cond_aa
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoStart:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    iget-boolean v1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isStartHandleTouched:Z

    invoke-virtual {v0, p1, v1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->draw(Landroid/graphics/Canvas;Z)V

    .line 237
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoEnd:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    iget-boolean v1, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isStartHandleTouched:Z

    invoke-virtual {v0, p1, v1}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->draw(Landroid/graphics/Canvas;Z)V

    :goto_b8
    return-void
.end method

.method public onUp(Landroid/view/MotionEvent;)Z
    .registers 3

    const/4 v0, 0x0

    .line 77
    iput-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isCaretHandleTouched:Z

    .line 78
    iput-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isStartHandleTouched:Z

    .line 79
    iput-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_isEndHandleTouched:Z

    .line 80
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoCaret:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->clearInitialTouch()V

    .line 81
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoStart:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->clearInitialTouch()V

    .line 82
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod;->_yoyoEnd:Ltextwarrior/android/YoyoNavigationMethod$Yoyo;

    invoke-virtual {v0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->clearInitialTouch()V

    .line 83
    invoke-super {p0, p1}, Ltextwarrior/android/TouchNavigationMethod;->onUp(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1
.end method

###### Class textwarrior.android.YoyoNavigationMethod.Yoyo (textwarrior.android.YoyoNavigationMethod$Yoyo)
.class Ltextwarrior/android/YoyoNavigationMethod$Yoyo;
.super Ljava/lang/Object;
.source "YoyoNavigationMethod.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/android/YoyoNavigationMethod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Yoyo"
.end annotation


# static fields
.field private static final YOYO_HANDLE_ALPHA:I = 0xb4

.field private static final YOYO_HANDLE_COLOR:I = -0xffff01


# instance fields
.field public final HANDLE_BLOAT:Landroid/graphics/Rect;

.field private final HANDLE_RECT:Landroid/graphics/Rect;

.field private final YOYO_STRING_RESTING_HEIGHT:I

.field private _anchorX:I

.field private _anchorY:I

.field private final _brush:Landroid/graphics/Paint;

.field private _handleX:I

.field private _handleY:I

.field private _isShow:Z

.field private _xOffset:I

.field private _yOffset:I

.field final synthetic this$0:Ltextwarrior/android/YoyoNavigationMethod;


# direct methods
.method public constructor <init>(Ltextwarrior/android/YoyoNavigationMethod;)V
    .registers 7

    .line 276
    iput-object p1, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->this$0:Ltextwarrior/android/YoyoNavigationMethod;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 253
    invoke-static {p1}, Ltextwarrior/android/YoyoNavigationMethod;->-$$Nest$fget_yoyoSize(Ltextwarrior/android/YoyoNavigationMethod;)I

    move-result v0

    div-int/lit8 v0, v0, 0x3

    iput v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->YOYO_STRING_RESTING_HEIGHT:I

    .line 254
    new-instance v1, Landroid/graphics/Rect;

    invoke-static {p1}, Ltextwarrior/android/YoyoNavigationMethod;->-$$Nest$fget_yoyoSize(Ltextwarrior/android/YoyoNavigationMethod;)I

    move-result v2

    invoke-static {p1}, Ltextwarrior/android/YoyoNavigationMethod;->-$$Nest$fget_yoyoSize(Ltextwarrior/android/YoyoNavigationMethod;)I

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v1, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->HANDLE_RECT:Landroid/graphics/Rect;

    .line 258
    iput v4, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_anchorX:I

    .line 259
    iput v4, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_anchorY:I

    .line 262
    iput v4, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleX:I

    .line 263
    iput v4, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleY:I

    .line 267
    iput v4, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_xOffset:I

    .line 268
    iput v4, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_yOffset:I

    .line 277
    invoke-virtual {p0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->getRadius()I

    move-result v2

    .line 278
    new-instance v3, Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v0

    invoke-direct {v3, v2, v4, v4, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v3, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->HANDLE_BLOAT:Landroid/graphics/Rect;

    .line 284
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_brush:Landroid/graphics/Paint;

    .line 285
    iget-object p1, p1, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->getColorScheme()Ltextwarrior/common/ColorScheme;

    move-result-object p1

    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->CARET_BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {p1, v1}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p1, 0x1

    .line 287
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    return-void
.end method

.method private invalidateYoyo()V
    .registers 7

    .line 340
    iget v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleX:I

    invoke-virtual {p0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->getRadius()I

    move-result v1

    add-int/2addr v0, v1

    .line 342
    iget v1, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_anchorX:I

    if-lt v0, v1, :cond_11

    add-int/lit8 v0, v0, 0x1

    move v5, v1

    move v1, v0

    move v0, v5

    goto :goto_13

    :cond_11
    add-int/lit8 v1, v1, 0x1

    .line 351
    :goto_13
    iget v2, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleY:I

    iget v3, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_anchorY:I

    if-lt v2, v3, :cond_1c

    move v5, v3

    move v3, v2

    move v2, v5

    .line 361
    :cond_1c
    iget-object v4, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->this$0:Ltextwarrior/android/YoyoNavigationMethod;

    iget-object v4, v4, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v4, v0, v2, v1, v3}, Ltextwarrior/android/FreeScrollingTextField;->invalidate(IIII)V

    .line 362
    invoke-virtual {p0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->invalidateHandle()V

    return-void
.end method


# virtual methods
.method public attachYoyo(II)V
    .registers 3

    .line 322
    invoke-direct {p0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->invalidateYoyo()V

    .line 323
    invoke-virtual {p0, p1, p2}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->setRestingCoord(II)V

    .line 324
    invoke-direct {p0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->invalidateYoyo()V

    return-void
.end method

.method public clearInitialTouch()V
    .registers 2

    const/4 v0, 0x0

    .line 406
    iput v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_xOffset:I

    .line 407
    iput v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_yOffset:I

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;Z)V
    .registers 16

    .line 304
    invoke-virtual {p0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->getRadius()I

    move-result p2

    .line 306
    iget v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_anchorX:I

    int-to-float v2, v0

    iget v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_anchorY:I

    int-to-float v3, v0

    iget v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleX:I

    add-int/2addr v0, p2

    int-to-float v4, v0

    iget v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleY:I

    add-int/2addr v0, p2

    int-to-float v5, v0

    iget-object v6, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_brush:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 308
    new-instance v8, Landroid/graphics/RectF;

    iget v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_anchorX:I

    sub-int/2addr v0, p2

    int-to-float v0, v0

    iget v1, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_anchorY:I

    div-int/lit8 v2, p2, 0x2

    sub-int/2addr v1, v2

    iget v3, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->YOYO_STRING_RESTING_HEIGHT:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iget v3, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleX:I

    mul-int/lit8 p2, p2, 0x2

    add-int/2addr v3, p2

    int-to-float p2, v3

    iget v3, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleY:I

    add-int/2addr v3, v2

    int-to-float v2, v3

    invoke-direct {v8, v0, v1, p2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v9, 0x42700000    # 60.0f

    const/high16 v10, 0x42700000    # 60.0f

    const/4 v11, 0x1

    iget-object v12, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_brush:Landroid/graphics/Paint;

    move-object v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 310
    new-instance p2, Landroid/graphics/RectF;

    iget v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleX:I

    int-to-float v1, v0

    iget v2, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleY:I

    int-to-float v2, v2

    iget-object v3, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->HANDLE_RECT:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v3

    int-to-float v0, v0

    iget v3, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleY:I

    iget-object v4, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->HANDLE_RECT:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    invoke-direct {p2, v1, v2, v0, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_brush:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method public findNearestChar(II)Landroid/util/Pair;
    .registers 6

    .line 385
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->this$0:Ltextwarrior/android/YoyoNavigationMethod;

    invoke-virtual {v0, p1}, Ltextwarrior/android/YoyoNavigationMethod;->screenToViewX(I)I

    move-result p1

    iget v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_xOffset:I

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->getRadius()I

    move-result v0

    add-int/2addr p1, v0

    .line 386
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->this$0:Ltextwarrior/android/YoyoNavigationMethod;

    invoke-virtual {v0, p2}, Ltextwarrior/android/YoyoNavigationMethod;->screenToViewY(I)I

    move-result p2

    iget v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_yOffset:I

    sub-int/2addr p2, v0

    iget v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->YOYO_STRING_RESTING_HEIGHT:I

    sub-int/2addr p2, v0

    add-int/lit8 p2, p2, -0x2

    .line 388
    new-instance v0, Landroid/util/Pair;

    iget-object v1, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->this$0:Ltextwarrior/android/YoyoNavigationMethod;

    iget-object v1, v1, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1, p1, p2}, Ltextwarrior/android/FreeScrollingTextField;->coordToCharIndex(II)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->this$0:Ltextwarrior/android/YoyoNavigationMethod;

    iget-object v2, v2, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    .line 389
    invoke-virtual {v2, p1, p2}, Ltextwarrior/android/FreeScrollingTextField;->coordToCharIndexStrict(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method public final getRadius()I
    .registers 2

    .line 314
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->HANDLE_RECT:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public hide()V
    .registers 2

    const/4 v0, 0x0

    .line 419
    iput-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_isShow:Z

    return-void
.end method

.method public invalidateHandle()V
    .registers 7

    .line 366
    new-instance v0, Landroid/graphics/Rect;

    iget v1, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleX:I

    iget v2, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleY:I

    iget-object v3, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->HANDLE_RECT:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    add-int/2addr v3, v1

    iget v4, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleY:I

    iget-object v5, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->HANDLE_RECT:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 368
    iget-object v1, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->this$0:Ltextwarrior/android/YoyoNavigationMethod;

    iget-object v1, v1, Ltextwarrior/android/YoyoNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1, v0}, Ltextwarrior/android/FreeScrollingTextField;->invalidate(Landroid/graphics/Rect;)V

    return-void
.end method

.method public isInHandle(II)Z
    .registers 5

    .line 423
    iget-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_isShow:Z

    if-eqz v0, :cond_1c

    iget v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleX:I

    if-lt p1, v0, :cond_1c

    iget-object v1, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->HANDLE_RECT:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_1c

    iget p1, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleY:I

    if-lt p2, p1, :cond_1c

    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->HANDLE_RECT:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p1, v0

    if-ge p2, p1, :cond_1c

    const/4 p1, 0x1

    goto :goto_1d

    :cond_1c
    const/4 p1, 0x0

    :goto_1d
    return p1
.end method

.method public isShow()Z
    .registers 2

    .line 411
    iget-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_isShow:Z

    return v0
.end method

.method public setHandleColor(I)V
    .registers 3

    .line 292
    iget-object v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_brush:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setInitialTouch(II)V
    .registers 4

    .line 401
    iget v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleX:I

    sub-int/2addr p1, v0

    iput p1, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_xOffset:I

    .line 402
    iget p1, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleY:I

    sub-int/2addr p2, p1

    iput p2, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_yOffset:I

    return-void
.end method

.method public setRestingCoord(II)V
    .registers 4

    .line 333
    iput p1, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_anchorX:I

    .line 334
    iput p2, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_anchorY:I

    .line 335
    invoke-virtual {p0}, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->getRadius()I

    move-result v0

    sub-int/2addr p1, v0

    iput p1, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleX:I

    .line 336
    iget p1, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->YOYO_STRING_RESTING_HEIGHT:I

    add-int/2addr p2, p1

    iput p2, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_handleY:I

    return-void
.end method

.method public show()V
    .registers 2

    const/4 v0, 0x1

    .line 415
    iput-boolean v0, p0, Ltextwarrior/android/YoyoNavigationMethod$Yoyo;->_isShow:Z

    return-void
.end method
