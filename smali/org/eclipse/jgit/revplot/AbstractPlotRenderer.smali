###### Class org.eclipse.jgit.revplot.AbstractPlotRenderer (org.eclipse.jgit.revplot.AbstractPlotRenderer)
.class public abstract Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;
.super Ljava/lang/Object;
.source "AbstractPlotRenderer.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T",
        "Lane:Lorg/eclipse/jgit/revplot/PlotLane;",
        "TColor:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final LANE_WIDTH:I = 0xe

.field private static final LEFT_PAD:I = 0x2

.field private static final LINE_WIDTH:I = 0x2


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static computeDotSize(I)I
    .registers 2

    const/16 v0, 0xe

    .line 161
    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    int-to-float p0, p0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p0, v0

    float-to-int p0, p0

    and-int/lit8 v0, p0, 0x1

    add-int/2addr p0, v0

    return p0
.end method

.method private static laneC(Lorg/eclipse/jgit/revplot/PlotLane;)I
    .registers 1

    .line 258
    invoke-static {p0}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->laneX(Lorg/eclipse/jgit/revplot/PlotLane;)I

    move-result p0

    add-int/lit8 p0, p0, 0x7

    return p0
.end method

.method private static laneX(Lorg/eclipse/jgit/revplot/PlotLane;)I
    .registers 1

    if-eqz p0, :cond_7

    .line 253
    invoke-virtual {p0}, Lorg/eclipse/jgit/revplot/PlotLane;->getPosition()I

    move-result p0

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :goto_8
    mul-int/lit8 p0, p0, 0xe

    add-int/lit8 p0, p0, 0x2

    return p0
.end method


# virtual methods
.method protected abstract drawBoundaryDot(IIII)V
.end method

.method protected abstract drawCommitDot(IIII)V
.end method

.method protected abstract drawLabel(IILorg/eclipse/jgit/lib/Ref;)I
.end method

.method protected abstract drawLine(Ljava/lang/Object;IIIII)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TTColor;IIIII)V"
        }
    .end annotation
.end method

.method protected abstract drawText(Ljava/lang/String;II)V
.end method

.method protected abstract laneColor(Lorg/eclipse/jgit/revplot/PlotLane;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT",
            "Lane;",
            ")TTColor;"
        }
    .end annotation
.end method

.method protected paintCommit(Lorg/eclipse/jgit/revplot/PlotCommit;I)V
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/eclipse/jgit/revplot/PlotCommit<",
            "TT",
            "Lane;",
            ">;I)V"
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    .line 63
    invoke-static/range {p2 .. p2}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->computeDotSize(I)I

    move-result v10

    .line 64
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/revplot/PlotCommit;->getLane()Lorg/eclipse/jgit/revplot/PlotLane;

    move-result-object v0

    .line 65
    invoke-static {v0}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->laneC(Lorg/eclipse/jgit/revplot/PlotLane;)I

    move-result v11

    .line 66
    invoke-virtual {v7, v0}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->laneColor(Lorg/eclipse/jgit/revplot/PlotLane;)Ljava/lang/Object;

    move-result-object v12

    .line 69
    iget-object v13, v8, Lorg/eclipse/jgit/revplot/PlotCommit;->passingLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    array-length v14, v13

    move v5, v11

    const/4 v6, 0x0

    :goto_1b
    if-lt v6, v14, :cond_189

    .line 76
    div-int/lit8 v0, v10, 0x2

    sub-int v0, v11, v0

    add-int/lit8 v13, v0, -0x1

    sub-int v0, v9, v10

    .line 77
    div-int/lit8 v14, v0, 0x2

    .line 79
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/revplot/PlotCommit;->getParentCount()I

    move-result v0

    const/16 v6, 0xe

    if-lez v0, :cond_bc

    add-int v0, v9, v10

    .line 81
    div-int/lit8 v16, v0, 0x2

    const/16 v17, 0x2

    move-object/from16 v0, p0

    move-object v1, v12

    move v2, v11

    move/from16 v3, p2

    move v4, v11

    move v15, v5

    move/from16 v5, v16

    move/from16 v16, v15

    move v15, v6

    move/from16 v6, v17

    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->drawLine(Ljava/lang/Object;IIIII)V

    .line 84
    iget-object v6, v8, Lorg/eclipse/jgit/revplot/PlotCommit;->mergingLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    array-length v5, v6

    move/from16 v4, v16

    const/4 v3, 0x0

    :goto_4d
    if-lt v3, v5, :cond_52

    move v5, v4

    goto/16 :goto_be

    :cond_52
    aget-object v0, v6, v3

    .line 86
    invoke-virtual {v7, v0}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->laneColor(Lorg/eclipse/jgit/revplot/PlotLane;)Ljava/lang/Object;

    move-result-object v16

    .line 87
    invoke-static {v0}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->laneC(Lorg/eclipse/jgit/revplot/PlotLane;)I

    move-result v2

    sub-int v0, v11, v2

    .line 88
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-le v0, v15, :cond_95

    if-ge v11, v2, :cond_69

    add-int/lit8 v0, v2, -0x7

    goto :goto_6b

    :cond_69
    add-int/lit8 v0, v2, 0x7

    :goto_6b
    move/from16 v17, v0

    .line 96
    div-int/lit8 v18, v9, 0x2

    const/16 v19, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move/from16 v20, v2

    move v2, v11

    move/from16 v21, v3

    move/from16 v3, v18

    move v15, v4

    move/from16 v4, v17

    move/from16 v23, v5

    move/from16 v5, v18

    move-object/from16 v24, v6

    move/from16 v6, v19

    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->drawLine(Ljava/lang/Object;IIIII)V

    const/4 v6, 0x2

    move/from16 v2, v17

    move/from16 v4, v20

    move/from16 v5, p2

    .line 97
    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->drawLine(Ljava/lang/Object;IIIII)V

    goto :goto_ad

    :cond_95
    move/from16 v20, v2

    move/from16 v21, v3

    move v15, v4

    move/from16 v23, v5

    move-object/from16 v24, v6

    .line 99
    div-int/lit8 v3, v9, 0x2

    const/4 v6, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move v2, v11

    move/from16 v4, v20

    move/from16 v5, p2

    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->drawLine(Ljava/lang/Object;IIIII)V

    :goto_ad
    move/from16 v0, v20

    .line 100
    invoke-static {v15, v0}, Ljava/lang/Math;->max(II)I

    move-result v4

    add-int/lit8 v3, v21, 0x1

    move/from16 v5, v23

    move-object/from16 v6, v24

    const/16 v15, 0xe

    goto :goto_4d

    :cond_bc
    move/from16 v16, v5

    .line 105
    :goto_be
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/revplot/PlotCommit;->getChildCount()I

    move-result v0

    if-lez v0, :cond_152

    .line 106
    iget-object v15, v8, Lorg/eclipse/jgit/revplot/PlotCommit;->forkingOffLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    array-length v6, v15

    const/4 v4, 0x0

    :goto_c8
    if-lt v4, v6, :cond_e5

    .line 126
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/revplot/PlotCommit;->getChildCount()I

    move-result v0

    .line 127
    iget-object v1, v8, Lorg/eclipse/jgit/revplot/PlotCommit;->forkingOffLanes:[Lorg/eclipse/jgit/revplot/PlotLane;

    array-length v1, v1

    sub-int/2addr v0, v1

    if-lez v0, :cond_e1

    const/4 v3, 0x0

    const/4 v6, 0x2

    move-object/from16 v0, p0

    move-object v1, v12

    move v2, v11

    move v4, v11

    move v11, v5

    move v5, v14

    .line 129
    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->drawLine(Ljava/lang/Object;IIIII)V

    goto :goto_e2

    :cond_e1
    move v11, v5

    :goto_e2
    move v5, v11

    goto/16 :goto_152

    .line 106
    :cond_e5
    aget-object v0, v15, v4

    .line 108
    invoke-virtual {v7, v0}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->laneColor(Lorg/eclipse/jgit/revplot/PlotLane;)Ljava/lang/Object;

    move-result-object v16

    .line 109
    invoke-static {v0}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->laneC(Lorg/eclipse/jgit/revplot/PlotLane;)I

    move-result v3

    sub-int v0, v11, v3

    .line 110
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v2, 0xe

    if-le v0, v2, :cond_12b

    if-ge v11, v3, :cond_fe

    add-int/lit8 v0, v3, -0x7

    goto :goto_100

    :cond_fe
    add-int/lit8 v0, v3, 0x7

    :goto_100
    move/from16 v17, v0

    .line 118
    div-int/lit8 v18, v9, 0x2

    const/16 v19, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move/from16 v20, v2

    move v2, v11

    move/from16 v21, v3

    move/from16 v3, v18

    move/from16 v22, v4

    move/from16 v4, v17

    move-object/from16 v23, v12

    move v12, v5

    move/from16 v5, v18

    move/from16 v24, v6

    move/from16 v6, v19

    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->drawLine(Ljava/lang/Object;IIIII)V

    const/4 v5, 0x0

    const/4 v6, 0x2

    move/from16 v2, v17

    move/from16 v4, v21

    .line 119
    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->drawLine(Ljava/lang/Object;IIIII)V

    goto :goto_144

    :cond_12b
    move/from16 v20, v2

    move/from16 v21, v3

    move/from16 v22, v4

    move/from16 v24, v6

    move-object/from16 v23, v12

    move v12, v5

    .line 121
    div-int/lit8 v3, v9, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x2

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move v2, v11

    move/from16 v4, v21

    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->drawLine(Ljava/lang/Object;IIIII)V

    :goto_144
    move/from16 v0, v21

    .line 123
    invoke-static {v12, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v4, v22, 0x1

    move-object/from16 v12, v23

    move/from16 v6, v24

    goto/16 :goto_c8

    .line 132
    :cond_152
    :goto_152
    sget-object v0, Lorg/eclipse/jgit/revwalk/RevFlag;->UNINTERESTING:Lorg/eclipse/jgit/revwalk/RevFlag;

    invoke-virtual {v8, v0}, Lorg/eclipse/jgit/revplot/PlotCommit;->has(Lorg/eclipse/jgit/revwalk/RevFlag;)Z

    move-result v0

    if-eqz v0, :cond_15e

    .line 133
    invoke-virtual {v7, v13, v14, v10, v10}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->drawBoundaryDot(IIII)V

    goto :goto_161

    .line 135
    :cond_15e
    invoke-virtual {v7, v13, v14, v10, v10}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->drawCommitDot(IIII)V

    :goto_161
    add-int/lit8 v5, v5, 0x7

    add-int/2addr v13, v10

    .line 137
    invoke-static {v5, v13}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v0, v0, 0x8

    .line 138
    iget-object v1, v8, Lorg/eclipse/jgit/revplot/PlotCommit;->refs:[Lorg/eclipse/jgit/lib/Ref;

    array-length v1, v1

    const/4 v15, 0x0

    :goto_16e
    if-lt v15, v1, :cond_179

    .line 143
    invoke-virtual/range {p1 .. p1}, Lorg/eclipse/jgit/revplot/PlotCommit;->getShortMessage()Ljava/lang/String;

    move-result-object v1

    add-int/2addr v0, v10

    .line 144
    invoke-virtual {v7, v1, v0, v9}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->drawText(Ljava/lang/String;II)V

    return-void

    :cond_179
    add-int v2, v0, v10

    .line 140
    div-int/lit8 v3, v9, 0x2

    iget-object v4, v8, Lorg/eclipse/jgit/revplot/PlotCommit;->refs:[Lorg/eclipse/jgit/lib/Ref;

    aget-object v4, v4, v15

    invoke-virtual {v7, v2, v3, v4}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->drawLabel(IILorg/eclipse/jgit/lib/Ref;)I

    move-result v2

    add-int/2addr v0, v2

    add-int/lit8 v15, v15, 0x1

    goto :goto_16e

    :cond_189
    move/from16 v16, v5

    move-object/from16 v23, v12

    .line 69
    aget-object v0, v13, v6

    .line 70
    invoke-static {v0}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->laneC(Lorg/eclipse/jgit/revplot/PlotLane;)I

    move-result v12

    .line 71
    invoke-virtual {v7, v0}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->laneColor(Lorg/eclipse/jgit/revplot/PlotLane;)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v15, 0x2

    move-object/from16 v0, p0

    move v2, v12

    move v4, v12

    move/from16 v5, p2

    move/from16 v17, v6

    move v6, v15

    .line 72
    invoke-virtual/range {v0 .. v6}, Lorg/eclipse/jgit/revplot/AbstractPlotRenderer;->drawLine(Ljava/lang/Object;IIIII)V

    move/from16 v0, v16

    .line 73
    invoke-static {v0, v12}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v6, v17, 0x1

    move-object/from16 v12, v23

    goto/16 :goto_1b
.end method
