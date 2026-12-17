###### Class textwarrior.android.TouchNavigationMethod (textwarrior.android.TouchNavigationMethod)
.class public Ltextwarrior/android/TouchNavigationMethod;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "TouchNavigationMethod.java"


# static fields
.field private static final DEBUG:Z = true

.field protected static SCROLL_EDGE_SLOP:I = 0xa

.field protected static TOUCH_SLOP:I

.field private static final _caretBloat:Landroid/graphics/Rect;


# instance fields
.field private _gestureDetector:Landroid/view/GestureDetector;

.field protected _isCaretTouched:Z

.field protected _textField:Ltextwarrior/android/FreeScrollingTextField;

.field private fling:I

.field private lastDist:F

.field private lastSize:F

.field private lastX:F

.field private lastY:F


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 459
    new-instance v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    sput-object v0, Ltextwarrior/android/TouchNavigationMethod;->_caretBloat:Landroid/graphics/Rect;

    const/16 v0, 0xc

    .line 519
    sput v0, Ltextwarrior/android/TouchNavigationMethod;->TOUCH_SLOP:I

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 544
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_isCaretTouched:Z

    return-void
.end method

.method public constructor <init>(Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 3

    .line 47
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_isCaretTouched:Z

    .line 48
    iput-object p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    .line 49
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_gestureDetector:Landroid/view/GestureDetector;

    const/4 p1, 0x1

    .line 50
    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->setIsLongpressEnabled(Z)V

    return-void
.end method

.method private dragCaret(Landroid/view/MotionEvent;)V
    .registers 7

    .line 195
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->isSelectText()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_14

    invoke-direct {p0}, Ltextwarrior/android/TouchNavigationMethod;->isDragSelect()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 197
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField;->selectText(Z)V

    .line 200
    :cond_14
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    iget-object v2, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v2}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v0, v2

    .line 201
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    iget-object v3, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v3}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingTop()I

    move-result v3

    sub-int/2addr v2, v3

    .line 206
    sget v3, Ltextwarrior/android/TouchNavigationMethod;->SCROLL_EDGE_SLOP:I

    if-ge v0, v3, :cond_38

    .line 208
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField;->autoScrollCaret(I)Z

    move-result v0

    goto :goto_66

    .line 210
    :cond_38
    iget-object v3, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v3}, Ltextwarrior/android/FreeScrollingTextField;->getContentWidth()I

    move-result v3

    sget v4, Ltextwarrior/android/TouchNavigationMethod;->SCROLL_EDGE_SLOP:I

    sub-int/2addr v3, v4

    if-lt v0, v3, :cond_4b

    .line 212
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField;->autoScrollCaret(I)Z

    move-result v0

    goto :goto_66

    :cond_4b
    const/4 v0, 0x0

    if-ge v2, v4, :cond_55

    .line 216
    iget-object v1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1, v0}, Ltextwarrior/android/FreeScrollingTextField;->autoScrollCaret(I)Z

    move-result v0

    goto :goto_66

    .line 218
    :cond_55
    iget-object v3, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v3}, Ltextwarrior/android/FreeScrollingTextField;->getContentHeight()I

    move-result v3

    sget v4, Ltextwarrior/android/TouchNavigationMethod;->SCROLL_EDGE_SLOP:I

    sub-int/2addr v3, v4

    if-lt v2, v3, :cond_66

    .line 220
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0, v1}, Ltextwarrior/android/FreeScrollingTextField;->autoScrollCaret(I)Z

    move-result v0

    :cond_66
    :goto_66
    if-nez v0, :cond_8c

    .line 225
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->stopAutoScrollCaret()V

    .line 226
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    .line 227
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p0, v1}, Ltextwarrior/android/TouchNavigationMethod;->screenToViewX(I)I

    move-result v1

    .line 228
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Ltextwarrior/android/TouchNavigationMethod;->screenToViewY(I)I

    move-result p1

    .line 226
    invoke-virtual {v0, v1, p1}, Ltextwarrior/android/FreeScrollingTextField;->coordToCharIndex(II)I

    move-result p1

    if-ltz p1, :cond_8c

    .line 232
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0, p1}, Ltextwarrior/android/FreeScrollingTextField;->moveCaret(I)V

    :cond_8c
    return-void
.end method

.method private final isDragSelect()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method private log()V
    .registers 1

    return-void
.end method

.method private log(Ljava/lang/String;)V
    .registers 5

    .line 551
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "------------------>TouchNavigationMethod:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method private onTouchZoon(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 303
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_6a

    .line 305
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ne v0, v3, :cond_6a

    .line 307
    iget v0, p0, Ltextwarrior/android/TouchNavigationMethod;->lastDist:F

    cmpl-float v0, v0, v1

    const/4 v3, 0x1

    if-nez v0, :cond_55

    .line 308
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    sub-float/2addr v0, v4

    .line 309
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v4

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    sub-float/2addr v4, v5

    mul-float/2addr v0, v0

    mul-float/2addr v4, v4

    add-float/2addr v0, v4

    float-to-double v4, v0

    .line 310
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v0, v4

    iput v0, p0, Ltextwarrior/android/TouchNavigationMethod;->lastDist:F

    .line 311
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    add-float/2addr v0, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v0, v4

    iput v0, p0, Ltextwarrior/android/TouchNavigationMethod;->lastX:F

    .line 312
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    add-float/2addr v0, v2

    div-float/2addr v0, v4

    iput v0, p0, Ltextwarrior/android/TouchNavigationMethod;->lastY:F

    .line 313
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->getTextSize()F

    move-result v0

    iput v0, p0, Ltextwarrior/android/TouchNavigationMethod;->lastSize:F

    .line 316
    :cond_55
    invoke-direct {p0, p1}, Ltextwarrior/android/TouchNavigationMethod;->spacing(Landroid/view/MotionEvent;)F

    move-result p1

    .line 317
    iget v0, p0, Ltextwarrior/android/TouchNavigationMethod;->lastDist:F

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_69

    .line 318
    iget-object v1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    iget v2, p0, Ltextwarrior/android/TouchNavigationMethod;->lastSize:F

    div-float/2addr p1, v0

    mul-float/2addr v2, p1

    float-to-int p1, v2

    invoke-virtual {v1, p1}, Ltextwarrior/android/FreeScrollingTextField;->setTextSize(I)V

    :cond_69
    return v3

    .line 326
    :cond_6a
    iput v1, p0, Ltextwarrior/android/TouchNavigationMethod;->lastDist:F

    return v2
.end method

.method private scrollView(FF)V
    .registers 6

    float-to-int p1, p1

    .line 239
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v0

    add-int/2addr p1, v0

    float-to-int p2, p2

    .line 240
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v0

    add-int/2addr p2, v0

    .line 246
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->getMaxScrollX()I

    move-result v0

    iget-object v1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    .line 247
    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v1

    .line 246
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x0

    if-le p1, v0, :cond_25

    move p1, v0

    goto :goto_28

    :cond_25
    if-gez p1, :cond_28

    move p1, v1

    .line 257
    :cond_28
    :goto_28
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->getMaxScrollY()I

    move-result v0

    iget-object v2, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    .line 258
    invoke-virtual {v2}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v2

    .line 257
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-le p2, v0, :cond_3c

    move p2, v0

    goto :goto_3f

    :cond_3c
    if-gez p2, :cond_3f

    move p2, v1

    .line 269
    :cond_3f
    :goto_3f
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0, p1, p2}, Ltextwarrior/android/FreeScrollingTextField;->smoothScrollTo(II)V

    return-void
.end method

.method private spacing(Landroid/view/MotionEvent;)F
    .registers 6

    const/4 v0, 0x0

    .line 296
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    sub-float/2addr v1, v3

    .line 297
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr v0, p1

    mul-float/2addr v1, v1

    mul-float/2addr v0, v0

    add-float/2addr v1, v0

    float-to-double v0, v1

    .line 298
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method


# virtual methods
.method public getCaretBloat()Landroid/graphics/Rect;
    .registers 2

    .line 469
    sget-object v0, Ltextwarrior/android/TouchNavigationMethod;->_caretBloat:Landroid/graphics/Rect;

    return-object v0
.end method

.method protected final getPointerId(Landroid/view/MotionEvent;)I
    .registers 3

    .line 479
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const v0, 0xff00

    and-int/2addr p1, v0

    shr-int/lit8 p1, p1, 0x8

    return p1
.end method

.method public isNearChar(III)Z
    .registers 6

    .line 533
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0, p3}, Ltextwarrior/android/FreeScrollingTextField;->getBoundingBox(I)Landroid/graphics/Rect;

    move-result-object p3

    .line 535
    iget v0, p3, Landroid/graphics/Rect;->top:I

    sget v1, Ltextwarrior/android/TouchNavigationMethod;->TOUCH_SLOP:I

    sub-int/2addr v0, v1

    if-lt p2, v0, :cond_24

    iget v0, p3, Landroid/graphics/Rect;->bottom:I

    sget v1, Ltextwarrior/android/TouchNavigationMethod;->TOUCH_SLOP:I

    add-int/2addr v0, v1

    if-ge p2, v0, :cond_24

    iget p2, p3, Landroid/graphics/Rect;->left:I

    sget v0, Ltextwarrior/android/TouchNavigationMethod;->TOUCH_SLOP:I

    sub-int/2addr p2, v0

    if-lt p1, p2, :cond_24

    iget p2, p3, Landroid/graphics/Rect;->right:I

    sget p3, Ltextwarrior/android/TouchNavigationMethod;->TOUCH_SLOP:I

    add-int/2addr p2, p3

    if-ge p1, p2, :cond_24

    const/4 p1, 0x1

    goto :goto_25

    :cond_24
    const/4 p1, 0x0

    :goto_25
    return p1
.end method

.method public final isRightHanded()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public onChiralityChanged(Z)V
    .registers 2

    return-void
.end method

.method public onColorSchemeChanged(Ltextwarrior/common/ColorScheme;)V
    .registers 2

    return-void
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .registers 6

    const/4 v0, 0x1

    .line 356
    iput-boolean v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_isCaretTouched:Z

    .line 357
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p0, v1}, Ltextwarrior/android/TouchNavigationMethod;->screenToViewX(I)I

    move-result v1

    .line 358
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Ltextwarrior/android/TouchNavigationMethod;->screenToViewY(I)I

    move-result p1

    .line 359
    iget-object v2, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v2, v1, p1}, Ltextwarrior/android/FreeScrollingTextField;->coordToCharIndex(II)I

    move-result p1

    if-ltz p1, :cond_58

    .line 382
    iget-object v1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1, p1}, Ltextwarrior/android/FreeScrollingTextField;->moveCaret(I)V

    .line 383
    iget-object v1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->createDocumentProvider()Ltextwarrior/common/DocumentProvider;

    move-result-object v1

    move v2, p1

    :goto_29
    if-ltz v2, :cond_39

    .line 387
    invoke-virtual {v1, v2}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result v3

    .line 388
    invoke-static {v3}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v3

    if-nez v3, :cond_36

    goto :goto_39

    :cond_36
    add-int/lit8 v2, v2, -0x1

    goto :goto_29

    :cond_39
    :goto_39
    if-eq v2, p1, :cond_3d

    add-int/lit8 v2, v2, 0x1

    :cond_3d
    :goto_3d
    if-ltz p1, :cond_4d

    .line 395
    invoke-virtual {v1, p1}, Ltextwarrior/common/DocumentProvider;->charAt(I)C

    move-result v3

    .line 396
    invoke-static {v3}, Ljava/lang/Character;->isJavaIdentifierPart(C)Z

    move-result v3

    if-nez v3, :cond_4a

    goto :goto_4d

    :cond_4a
    add-int/lit8 p1, p1, 0x1

    goto :goto_3d

    .line 399
    :cond_4d
    :goto_4d
    iget-object v1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1, v0}, Ltextwarrior/android/FreeScrollingTextField;->selectText(Z)V

    .line 400
    iget-object v1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    sub-int/2addr p1, v2

    invoke-virtual {v1, v2, p1}, Ltextwarrior/android/FreeScrollingTextField;->setSelectionRange(II)V

    :cond_58
    return v0
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 57
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p0, v0}, Ltextwarrior/android/TouchNavigationMethod;->screenToViewX(I)I

    move-result v0

    .line 58
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Ltextwarrior/android/TouchNavigationMethod;->screenToViewY(I)I

    move-result p1

    .line 59
    iget-object v1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getCaretPosition()I

    move-result v1

    invoke-virtual {p0, v0, p1, v1}, Ltextwarrior/android/TouchNavigationMethod;->isNearChar(III)Z

    move-result v1

    iput-boolean v1, p0, Ltextwarrior/android/TouchNavigationMethod;->_isCaretTouched:Z

    .line 61
    iget-object v1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->isFlingScrolling()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2e

    .line 63
    iget-object p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->stopFlingScrolling()V

    goto :goto_67

    .line 65
    :cond_2e
    iget-object v1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->isSelectText()Z

    move-result v1

    if-eqz v1, :cond_67

    .line 67
    iget-object v1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getSelectionStart()I

    move-result v1

    invoke-virtual {p0, v0, p1, v1}, Ltextwarrior/android/TouchNavigationMethod;->isNearChar(III)Z

    move-result v1

    if-eqz v1, :cond_4f

    .line 69
    iget-object p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->focusSelectionStart()V

    .line 70
    iget-object p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1, v2}, Ltextwarrior/android/FreeScrollingTextField;->performHapticFeedback(I)Z

    .line 71
    iput-boolean v3, p0, Ltextwarrior/android/TouchNavigationMethod;->_isCaretTouched:Z

    goto :goto_67

    .line 73
    :cond_4f
    iget-object v1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getSelectionEnd()I

    move-result v1

    invoke-virtual {p0, v0, p1, v1}, Ltextwarrior/android/TouchNavigationMethod;->isNearChar(III)Z

    move-result p1

    if-eqz p1, :cond_67

    .line 75
    iget-object p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->focusSelectionEnd()V

    .line 76
    iget-object p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1, v2}, Ltextwarrior/android/FreeScrollingTextField;->performHapticFeedback(I)Z

    .line 77
    iput-boolean v3, p0, Ltextwarrior/android/TouchNavigationMethod;->_isCaretTouched:Z

    .line 81
    :cond_67
    :goto_67
    iget-boolean p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_isCaretTouched:Z

    if-eqz p1, :cond_70

    .line 83
    iget-object p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1, v2}, Ltextwarrior/android/FreeScrollingTextField;->performHapticFeedback(I)Z

    :cond_70
    return v3
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 8

    .line 281
    iget-boolean p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_isCaretTouched:Z

    const/4 v0, 0x1

    if-nez p1, :cond_19

    .line 283
    iget p1, p0, Ltextwarrior/android/TouchNavigationMethod;->fling:I

    const/4 v1, 0x0

    if-ne p1, v0, :cond_c

    move p4, v1

    goto :goto_10

    :cond_c
    const/4 v2, -0x1

    if-ne p1, v2, :cond_10

    move p3, v1

    .line 288
    :cond_10
    :goto_10
    iget-object p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    neg-float p3, p3

    float-to-int p3, p3

    neg-float p4, p4

    float-to-int p4, p4

    invoke-virtual {p1, p3, p4}, Ltextwarrior/android/FreeScrollingTextField;->flingScroll(II)V

    .line 290
    :cond_19
    invoke-virtual {p0, p2}, Ltextwarrior/android/TouchNavigationMethod;->onUp(Landroid/view/MotionEvent;)Z

    return v0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .registers 2

    .line 349
    invoke-virtual {p0, p1}, Ltextwarrior/android/TouchNavigationMethod;->onDoubleTap(Landroid/view/MotionEvent;)Z

    return-void
.end method

.method onPause()V
    .registers 1

    return-void
.end method

.method onResume()V
    .registers 1

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 8

    .line 159
    iget-boolean p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_isCaretTouched:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_9

    .line 161
    invoke-direct {p0, p2}, Ltextwarrior/android/TouchNavigationMethod;->dragCaret(Landroid/view/MotionEvent;)V

    goto :goto_32

    .line 163
    :cond_9
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    if-ne p1, v0, :cond_32

    .line 165
    iget p1, p0, Ltextwarrior/android/TouchNavigationMethod;->fling:I

    const/4 v1, -0x1

    if-nez p1, :cond_25

    .line 166
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float p1, p1, v2

    if-lez p1, :cond_23

    .line 167
    iput v0, p0, Ltextwarrior/android/TouchNavigationMethod;->fling:I

    goto :goto_25

    .line 169
    :cond_23
    iput v1, p0, Ltextwarrior/android/TouchNavigationMethod;->fling:I

    .line 171
    :cond_25
    :goto_25
    iget p1, p0, Ltextwarrior/android/TouchNavigationMethod;->fling:I

    const/4 v2, 0x0

    if-ne p1, v0, :cond_2c

    move p4, v2

    goto :goto_2f

    :cond_2c
    if-ne p1, v1, :cond_2f

    move p3, v2

    .line 176
    :cond_2f
    :goto_2f
    invoke-direct {p0, p3, p4}, Ltextwarrior/android/TouchNavigationMethod;->scrollView(FF)V

    .line 182
    :cond_32
    :goto_32
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    if-ne p1, v0, :cond_3d

    .line 184
    invoke-virtual {p0, p2}, Ltextwarrior/android/TouchNavigationMethod;->onUp(Landroid/view/MotionEvent;)Z

    :cond_3d
    return v0
.end method

.method public onShowPress(Landroid/view/MotionEvent;)V
    .registers 2

    return-void
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 96
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p0, v0}, Ltextwarrior/android/TouchNavigationMethod;->screenToViewX(I)I

    move-result v0

    .line 97
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Ltextwarrior/android/TouchNavigationMethod;->screenToViewY(I)I

    move-result p1

    .line 98
    iget-object v1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v1, v0, p1}, Ltextwarrior/android/FreeScrollingTextField;->coordToCharIndex(II)I

    move-result v1

    .line 100
    iget-object v2, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v2}, Ltextwarrior/android/FreeScrollingTextField;->isSelectText()Z

    move-result v2

    if-eqz v2, :cond_55

    .line 102
    iget-object v2, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v2, v0, p1}, Ltextwarrior/android/FreeScrollingTextField;->coordToCharIndexStrict(II)I

    move-result v2

    .line 103
    iget-object v3, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v3, v2}, Ltextwarrior/android/FreeScrollingTextField;->inSelectionRange(I)Z

    move-result v3

    if-nez v3, :cond_5c

    iget-object v3, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    .line 104
    invoke-virtual {v3}, Ltextwarrior/android/FreeScrollingTextField;->getSelectionStart()I

    move-result v3

    invoke-virtual {p0, v0, p1, v3}, Ltextwarrior/android/TouchNavigationMethod;->isNearChar(III)Z

    move-result v3

    if-nez v3, :cond_5c

    iget-object v3, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    .line 105
    invoke-virtual {v3}, Ltextwarrior/android/FreeScrollingTextField;->getSelectionEnd()I

    move-result v3

    invoke-virtual {p0, v0, p1, v3}, Ltextwarrior/android/TouchNavigationMethod;->isNearChar(III)Z

    move-result p1

    if-eqz p1, :cond_47

    goto :goto_5c

    .line 111
    :cond_47
    iget-object p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ltextwarrior/android/FreeScrollingTextField;->selectText(Z)V

    if-ltz v2, :cond_5c

    .line 114
    iget-object p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1, v1}, Ltextwarrior/android/FreeScrollingTextField;->moveCaret(I)V

    goto :goto_5c

    :cond_55
    if-ltz v1, :cond_5c

    .line 122
    iget-object p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1, v1}, Ltextwarrior/android/FreeScrollingTextField;->moveCaret(I)V

    .line 128
    :cond_5c
    :goto_5c
    iget-object p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ltextwarrior/android/FreeScrollingTextField;->showIME(Z)V

    return v0
.end method

.method public onTextDrawComplete(Landroid/graphics/Canvas;)V
    .registers 2

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 335
    invoke-direct {p0, p1}, Ltextwarrior/android/TouchNavigationMethod;->onTouchZoon(Landroid/view/MotionEvent;)Z

    .line 336
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_18

    .line 338
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x1

    if-ne v1, v2, :cond_18

    .line 341
    invoke-virtual {p0, p1}, Ltextwarrior/android/TouchNavigationMethod;->onUp(Landroid/view/MotionEvent;)Z

    move-result v0

    :cond_18
    return v0
.end method

.method public onUp(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 146
    iget-object p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->stopAutoScrollCaret()V

    const/4 p1, 0x0

    .line 147
    iput-boolean p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_isCaretTouched:Z

    const/4 v0, 0x0

    .line 148
    iput v0, p0, Ltextwarrior/android/TouchNavigationMethod;->lastDist:F

    .line 149
    iput p1, p0, Ltextwarrior/android/TouchNavigationMethod;->fling:I

    .line 150
    iget-object p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->isSelectText()Z

    move-result p1

    if-eqz p1, :cond_1c

    .line 151
    iget-object p1, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_clipboardPanel:Ltextwarrior/android/ClipboardPanel;

    invoke-virtual {p1}, Ltextwarrior/android/ClipboardPanel;->show()V

    :cond_1c
    const/4 p1, 0x1

    return p1
.end method

.method protected final screenToViewX(I)I
    .registers 3

    .line 490
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingLeft()I

    move-result v0

    sub-int/2addr p1, v0

    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollX()I

    move-result v0

    add-int/2addr p1, v0

    return p1
.end method

.method protected final screenToViewY(I)I
    .registers 3

    .line 500
    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->getPaddingTop()I

    move-result v0

    sub-int/2addr p1, v0

    iget-object v0, p0, Ltextwarrior/android/TouchNavigationMethod;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v0

    add-int/2addr p1, v0

    return p1
.end method
