###### Class com.venter.hopweb.w.base.AutoLinefeedLayout (com.venter.hopweb.w.base.AutoLinefeedLayout)
.class public Lcom/venter/hopweb/w/base/AutoLinefeedLayout;
.super Landroid/view/ViewGroup;
.source "AutoLinefeedLayout.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 19
    invoke-direct {p0, p1, v0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    .line 15
    invoke-direct {p0, p1, p2, v0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 11
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private getDesiredHeight(I)I
    .registers 9

    .line 84
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getPaddingLeft()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getPaddingRight()I

    move-result v0

    sub-int/2addr p1, v0

    .line 86
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    const/4 v1, 0x0

    move v4, p1

    move v2, v1

    move v3, v2

    .line 88
    :goto_17
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getChildCount()I

    move-result v5

    if-ge v2, v5, :cond_36

    .line 89
    invoke-virtual {p0, v2}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 90
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    .line 91
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    if-ge v4, v6, :cond_2e

    add-int/2addr v0, v3

    move v4, p1

    move v3, v1

    :cond_2e
    sub-int/2addr v4, v6

    .line 98
    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_36
    add-int/2addr v0, v3

    return v0
.end method

.method private layoutHorizontal()V
    .registers 18

    .line 28
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getChildCount()I

    move-result v0

    .line 29
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getMeasuredWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    .line 30
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    .line 31
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getPaddingTop()I

    move-result v2

    .line 33
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getPaddingLeft()I

    move-result v3

    const/4 v4, 0x0

    move v6, v1

    move v5, v4

    move v7, v5

    :goto_1e
    if-ge v5, v0, :cond_57

    move-object/from16 v14, p0

    .line 39
    invoke-virtual {v14, v5}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    if-nez v9, :cond_29

    goto :goto_54

    .line 42
    :cond_29
    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I

    move-result v8

    const/16 v10, 0x8

    if-eq v8, v10, :cond_54

    .line 43
    invoke-virtual {v9}, Landroid/view/View;->getMeasuredWidth()I

    move-result v15

    .line 44
    invoke-virtual {v9}, Landroid/view/View;->getMeasuredHeight()I

    move-result v13

    if-ge v6, v15, :cond_42

    add-int/2addr v2, v7

    .line 49
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getPaddingLeft()I

    move-result v3

    move v6, v1

    move v7, v4

    :cond_42
    move-object/from16 v8, p0

    move v10, v3

    move v11, v2

    move v12, v15

    move/from16 v16, v13

    .line 53
    invoke-direct/range {v8 .. v13}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->setChildFrame(Landroid/view/View;IIII)V

    add-int/2addr v3, v15

    sub-int/2addr v6, v15

    move/from16 v8, v16

    .line 57
    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    :cond_54
    :goto_54
    add-int/lit8 v5, v5, 0x1

    goto :goto_1e

    :cond_57
    move-object/from16 v14, p0

    return-void
.end method

.method private setChildFrame(Landroid/view/View;IIII)V
    .registers 6

    add-int/2addr p4, p2

    add-int/2addr p5, p3

    .line 64
    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/view/View;->layout(IIII)V

    return-void
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .registers 6

    .line 24
    invoke-direct {p0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->layoutHorizontal()V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 7

    .line 69
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 70
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_15

    .line 72
    invoke-virtual {p0, v2}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {p0, v3, p1, p2}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->measureChild(Landroid/view/View;II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_15
    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_20

    if-nez v0, :cond_1c

    goto :goto_20

    .line 79
    :cond_1c
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onMeasure(II)V

    goto :goto_31

    .line 75
    :cond_20
    :goto_20
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 77
    invoke-direct {p0, p2}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->getDesiredHeight(I)I

    move-result p2

    const/high16 v0, 0x40000000    # 2.0f

    .line 76
    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onMeasure(II)V

    :goto_31
    return-void
.end method
