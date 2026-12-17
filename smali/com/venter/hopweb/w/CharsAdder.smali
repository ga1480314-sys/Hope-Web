###### Class com.venter.hopweb.w.CharsAdder (com.venter.hopweb.w.CharsAdder)
.class public Lcom/venter/hopweb/w/CharsAdder;
.super Landroid/widget/LinearLayout;
.source "CharsAdder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/w/CharsAdder$CharButton;
    }
.end annotation


# instance fields
.field public previewLayout:Landroid/widget/LinearLayout;

.field public previewTipTextView:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$5MFkzz_Vo0IQWx3VtkrXkQzPL20(Lcom/venter/hopweb/w/CharsAdder;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/w/CharsAdder;->lambda$init$3(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$YSibN7dzKw9G18Ar0HaY7EurOVI(Lcom/venter/hopweb/w/CharsAdder;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/w/CharsAdder;->lambda$init$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZIR1MQjY2uMIa2M5xKwqR73Tpyg(Lcom/venter/hopweb/w/CharsAdder;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/w/CharsAdder;->lambda$init$2(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$aIwX0OBSeWLtr8XSI40fe2VLHT4(Lcom/venter/hopweb/w/CharsAdder;Landroid/widget/HorizontalScrollView;Landroid/view/View;Landroid/view/View;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/venter/hopweb/w/CharsAdder;->lambda$init$4(Landroid/widget/HorizontalScrollView;Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uD0D8j8sOtiylzSrVesDZr903NY(Lcom/venter/hopweb/w/CharsAdder;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/venter/hopweb/w/CharsAdder;->lambda$init$1(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 47
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 48
    invoke-direct {p0}, Lcom/venter/hopweb/w/CharsAdder;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 52
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 53
    invoke-direct {p0}, Lcom/venter/hopweb/w/CharsAdder;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 57
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 58
    invoke-direct {p0}, Lcom/venter/hopweb/w/CharsAdder;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    .line 62
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 63
    invoke-direct {p0}, Lcom/venter/hopweb/w/CharsAdder;->init()V

    return-void
.end method

.method private getCharButton(ILandroid/view/View$OnClickListener;)Lcom/venter/hopweb/w/CharsAdder$CharButton;
    .registers 4

    .line 75
    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lcom/venter/hopweb/w/CharsAdder;->getCharButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/venter/hopweb/w/CharsAdder$CharButton;

    move-result-object p1

    return-object p1
.end method

.method private getCharButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/venter/hopweb/w/CharsAdder$CharButton;
    .registers 5

    .line 68
    new-instance v0, Lcom/venter/hopweb/w/CharsAdder$CharButton;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/venter/hopweb/w/CharsAdder$CharButton;-><init>(Lcom/venter/hopweb/w/CharsAdder;Landroid/content/Context;)V

    .line 69
    invoke-virtual {v0, p1}, Lcom/venter/hopweb/w/CharsAdder$CharButton;->setText(Ljava/lang/CharSequence;)V

    .line 70
    invoke-virtual {v0, p2}, Lcom/venter/hopweb/w/CharsAdder$CharButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private init()V
    .registers 17

    move-object/from16 v0, p0

    const/4 v1, 0x1

    .line 79
    invoke-virtual {v0, v1}, Lcom/venter/hopweb/w/CharsAdder;->setOrientation(I)V

    .line 80
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f05001b

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/venter/hopweb/w/CharsAdder;->setBackgroundColor(I)V

    .line 81
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2}, Lcom/venter/hopweb/w/CharsAdder;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v2, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 84
    new-instance v5, Landroid/widget/HorizontalScrollView;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 86
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const v6, 0x800013

    .line 87
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 89
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7}, Landroid/widget/HorizontalScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    invoke-virtual {v5, v1}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    .line 92
    invoke-virtual {v5, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 94
    new-instance v7, Landroid/view/View;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 95
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v8

    const v9, 0x7f050033

    invoke-static {v8, v9}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 96
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 97
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v10

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v10, v11}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v10

    invoke-direct {v8, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 96
    invoke-virtual {v7, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    new-instance v8, Landroid/view/View;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v8, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 100
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10, v9}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/view/View;->setBackgroundColor(I)V

    .line 101
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 102
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10, v11}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v10

    invoke-direct {v9, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 101
    invoke-virtual {v8, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    invoke-virtual {v0, v8}, Lcom/venter/hopweb/w/CharsAdder;->addView(Landroid/view/View;)V

    .line 105
    invoke-virtual {v0, v5}, Lcom/venter/hopweb/w/CharsAdder;->addView(Landroid/view/View;)V

    .line 106
    invoke-virtual {v0, v7}, Lcom/venter/hopweb/w/CharsAdder;->addView(Landroid/view/View;)V

    .line 108
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v7, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 109
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v9, 0x11

    .line 110
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v10, 0x0

    .line 111
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 113
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 114
    new-instance v13, Landroid/widget/HorizontalScrollView;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v13, v14}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 116
    new-instance v14, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v14, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    invoke-virtual {v12, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 119
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v3, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v6}, Landroid/widget/HorizontalScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    invoke-virtual {v13, v1}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    .line 122
    invoke-virtual {v13, v12}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 124
    invoke-virtual {v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 126
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v3, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/venter/hopweb/w/CharsAdder;->previewLayout:Landroid/widget/LinearLayout;

    .line 127
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v3, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const/16 v11, 0x8

    new-array v13, v11, [F

    aput v3, v13, v10

    aput v3, v13, v1

    const/4 v1, 0x2

    aput v3, v13, v1

    const/4 v1, 0x3

    aput v3, v13, v1

    const/4 v1, 0x4

    aput v3, v13, v1

    const/4 v1, 0x5

    aput v3, v13, v1

    const/4 v1, 0x6

    aput v3, v13, v1

    const/4 v1, 0x7

    aput v3, v13, v1

    .line 130
    iget-object v1, v0, Lcom/venter/hopweb/w/CharsAdder;->previewLayout:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 131
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v14

    const v15, 0x7f05001f

    invoke-static {v14, v15}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v14

    .line 132
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v15

    const v6, 0x7f0502e2

    invoke-static {v15, v6}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v6

    .line 130
    invoke-static {v3, v14, v6, v13}, Lcom/venter/hopweb/u/Utils;->getSpecialRippleDrawable(Landroid/content/Context;II[F)Landroid/graphics/drawable/RippleDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 134
    iget-object v1, v0, Lcom/venter/hopweb/w/CharsAdder;->previewLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 135
    iget-object v1, v0, Lcom/venter/hopweb/w/CharsAdder;->previewLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 136
    iget-object v1, v0, Lcom/venter/hopweb/w/CharsAdder;->previewLayout:Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v3, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    .line 137
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v9

    .line 138
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v13, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v13

    .line 139
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-static {v14, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v14

    .line 136
    invoke-virtual {v1, v3, v9, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 141
    new-instance v1, Landroid/widget/ImageView;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 142
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v3

    const v9, 0x7f07012c

    invoke-static {v3, v9}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 143
    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    const-string v9, "#309E2B"

    .line 144
    invoke-static {v9}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v3, v9}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 145
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v13

    const/high16 v14, 0x41700000    # 15.0f

    invoke-static {v13, v14}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-static {v15, v14}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v14

    invoke-direct {v9, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v9}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 147
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 149
    iget-object v3, v0, Lcom/venter/hopweb/w/CharsAdder;->previewLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 151
    new-instance v1, Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/venter/hopweb/w/CharsAdder;->previewTipTextView:Landroid/widget/TextView;

    .line 152
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    iget-object v1, v0, Lcom/venter/hopweb/w/CharsAdder;->previewTipTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 154
    iget-object v1, v0, Lcom/venter/hopweb/w/CharsAdder;->previewTipTextView:Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f05001c

    invoke-static {v3, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 155
    iget-object v1, v0, Lcom/venter/hopweb/w/CharsAdder;->previewTipTextView:Landroid/widget/TextView;

    const v3, 0x7f100215

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(I)V

    .line 156
    iget-object v1, v0, Lcom/venter/hopweb/w/CharsAdder;->previewTipTextView:Landroid/widget/TextView;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v3, v10, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 158
    iget-object v1, v0, Lcom/venter/hopweb/w/CharsAdder;->previewLayout:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/venter/hopweb/w/CharsAdder;->previewTipTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "preview_button_text"

    .line 160
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/venter/hopweb/u/TipsManager;->has(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_212

    .line 162
    iget-object v1, v0, Lcom/venter/hopweb/w/CharsAdder;->previewTipTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 165
    :cond_212
    iget-object v1, v0, Lcom/venter/hopweb/w/CharsAdder;->previewLayout:Landroid/widget/LinearLayout;

    .line 166
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    .line 167
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-static {v4, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    .line 168
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v9

    .line 169
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v13, v6}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v6

    .line 165
    invoke-static {v1, v3, v4, v9, v6}, Lcom/venter/hopweb/u/Utils;->setMargin(Landroid/view/View;IIII)V

    .line 171
    iget-object v1, v0, Lcom/venter/hopweb/w/CharsAdder;->previewLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    invoke-virtual {v0, v7}, Lcom/venter/hopweb/w/CharsAdder;->addView(Landroid/view/View;)V

    .line 175
    invoke-virtual {v5, v11}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 176
    invoke-virtual {v8, v11}, Landroid/view/View;->setVisibility(I)V

    .line 178
    sget-object v1, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-static {v1}, Lcom/venter/hopweb/EditorManager;->getMode(Ljava/io/File;)Ltextwarrior/common/Language$Type;

    move-result-object v1

    .line 181
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 182
    sget-object v4, Lcom/venter/hopweb/u/Settings;->i:Lcom/venter/hopweb/u/Settings;

    iget-object v4, v4, Lcom/venter/hopweb/u/Settings;->input_chars:Ljava/lang/String;

    const-string v6, " "

    invoke-virtual {v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 184
    new-instance v6, Lcom/venter/hopweb/w/CharsAdder$1;

    invoke-direct {v6, v0}, Lcom/venter/hopweb/w/CharsAdder$1;-><init>(Lcom/venter/hopweb/w/CharsAdder;)V

    const-string/jumbo v7, "\u2190"

    invoke-direct {v0, v7, v6}, Lcom/venter/hopweb/w/CharsAdder;->getCharButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/venter/hopweb/w/CharsAdder$CharButton;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 192
    new-instance v6, Lcom/venter/hopweb/w/CharsAdder$2;

    invoke-direct {v6, v0}, Lcom/venter/hopweb/w/CharsAdder$2;-><init>(Lcom/venter/hopweb/w/CharsAdder;)V

    const-string/jumbo v7, "\u2192"

    invoke-direct {v0, v7, v6}, Lcom/venter/hopweb/w/CharsAdder;->getCharButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/venter/hopweb/w/CharsAdder$CharButton;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 199
    sget-object v6, Ltextwarrior/common/Language$Type;->HTML:Ltextwarrior/common/Language$Type;

    const v7, 0x7f100158

    if-ne v1, v6, :cond_28e

    .line 201
    new-instance v6, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda0;

    invoke-direct {v6, v0}, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/w/CharsAdder;)V

    invoke-direct {v0, v7, v6}, Lcom/venter/hopweb/w/CharsAdder;->getCharButton(ILandroid/view/View$OnClickListener;)Lcom/venter/hopweb/w/CharsAdder$CharButton;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 205
    :cond_28e
    sget-object v6, Ltextwarrior/common/Language$Type;->CSS:Ltextwarrior/common/Language$Type;

    if-ne v1, v6, :cond_29e

    .line 207
    new-instance v6, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda1;

    invoke-direct {v6, v0}, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/w/CharsAdder;)V

    invoke-direct {v0, v7, v6}, Lcom/venter/hopweb/w/CharsAdder;->getCharButton(ILandroid/view/View$OnClickListener;)Lcom/venter/hopweb/w/CharsAdder$CharButton;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
    :cond_29e
    sget-object v6, Ltextwarrior/common/Language$Type;->JS:Ltextwarrior/common/Language$Type;

    if-ne v1, v6, :cond_2ae

    .line 222
    new-instance v6, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda2;

    invoke-direct {v6, v0}, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda2;-><init>(Lcom/venter/hopweb/w/CharsAdder;)V

    invoke-direct {v0, v7, v6}, Lcom/venter/hopweb/w/CharsAdder;->getCharButton(ILandroid/view/View$OnClickListener;)Lcom/venter/hopweb/w/CharsAdder$CharButton;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 227
    :cond_2ae
    new-instance v6, Lcom/venter/hopweb/w/CharsAdder$4;

    invoke-direct {v6, v0}, Lcom/venter/hopweb/w/CharsAdder$4;-><init>(Lcom/venter/hopweb/w/CharsAdder;)V

    const v7, 0x7f1000c0

    invoke-direct {v0, v7, v6}, Lcom/venter/hopweb/w/CharsAdder;->getCharButton(ILandroid/view/View$OnClickListener;)Lcom/venter/hopweb/w/CharsAdder$CharButton;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 257
    sget-object v6, Ltextwarrior/common/Language$Type;->HTML:Ltextwarrior/common/Language$Type;

    if-eq v1, v6, :cond_2c9

    sget-object v6, Ltextwarrior/common/Language$Type;->CSS:Ltextwarrior/common/Language$Type;

    if-eq v1, v6, :cond_2c9

    sget-object v6, Ltextwarrior/common/Language$Type;->PHP:Ltextwarrior/common/Language$Type;

    if-ne v1, v6, :cond_2e7

    .line 259
    :cond_2c9
    new-instance v1, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0}, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda3;-><init>(Lcom/venter/hopweb/w/CharsAdder;)V

    const v6, 0x7f10025a

    invoke-direct {v0, v6, v1}, Lcom/venter/hopweb/w/CharsAdder;->getCharButton(ILandroid/view/View$OnClickListener;)Lcom/venter/hopweb/w/CharsAdder$CharButton;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 277
    new-instance v1, Lcom/venter/hopweb/w/CharsAdder$6;

    invoke-direct {v1, v0}, Lcom/venter/hopweb/w/CharsAdder$6;-><init>(Lcom/venter/hopweb/w/CharsAdder;)V

    const v6, 0x7f100112

    invoke-direct {v0, v6, v1}, Lcom/venter/hopweb/w/CharsAdder;->getCharButton(ILandroid/view/View$OnClickListener;)Lcom/venter/hopweb/w/CharsAdder$CharButton;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 346
    :cond_2e7
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2eb
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2fb

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/venter/hopweb/w/CharsAdder$CharButton;

    .line 348
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_2eb

    .line 351
    :cond_2fb
    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f100126

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0, v5, v8}, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda4;-><init>(Lcom/venter/hopweb/w/CharsAdder;Landroid/widget/HorizontalScrollView;Landroid/view/View;)V

    invoke-direct {v0, v1, v2}, Lcom/venter/hopweb/w/CharsAdder;->getCharButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/venter/hopweb/w/CharsAdder$CharButton;

    move-result-object v1

    .line 360
    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 361
    new-instance v1, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda5;-><init>()V

    const-string/jumbo v2, "\u21b9"

    invoke-direct {v0, v2, v1}, Lcom/venter/hopweb/w/CharsAdder;->getCharButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/venter/hopweb/w/CharsAdder$CharButton;

    move-result-object v1

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 362
    :goto_321
    array-length v1, v4

    if-ge v10, v1, :cond_335

    .line 365
    aget-object v1, v4, v10

    new-instance v2, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda6;

    invoke-direct {v2, v4, v10}, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda6;-><init>([Ljava/lang/String;I)V

    invoke-direct {v0, v1, v2}, Lcom/venter/hopweb/w/CharsAdder;->getCharButton(Ljava/lang/String;Landroid/view/View$OnClickListener;)Lcom/venter/hopweb/w/CharsAdder$CharButton;

    move-result-object v1

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_321

    :cond_335
    return-void
.end method

.method private synthetic lambda$init$0(Landroid/view/View;)V
    .registers 4

    .line 202
    new-instance p1, Lcom/venter/hopweb/u/add/AddClass;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-direct {p1, v0, v1}, Lcom/venter/hopweb/u/add/AddClass;-><init>(Landroid/content/Context;Lcom/venter/hopweb/w/Editor;)V

    invoke-virtual {p1}, Lcom/venter/hopweb/u/add/AddClass;->builder()V

    return-void
.end method

.method private synthetic lambda$init$1(Landroid/view/View;)V
    .registers 10

    .line 208
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 209
    iget-object v0, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f100158

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 210
    iget-object v0, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v4

    sget-object v5, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v5, v5, Lcom/venter/hopweb/u/Vers;->OaAdd:[[Ljava/lang/Object;

    const/16 v6, 0xa

    aget-object v5, v5, v6

    const/4 v7, 0x0

    aget-object v5, v5, v7

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v4, v4, Lcom/venter/hopweb/u/Vers;->OaAdd:[[Ljava/lang/Object;

    aget-object v4, v4, v6

    aget-object v1, v4, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ")"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v7

    new-instance v1, Lcom/venter/hopweb/w/CharsAdder$3;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/w/CharsAdder$3;-><init>(Lcom/venter/hopweb/w/CharsAdder;)V

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 217
    invoke-virtual {p1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private synthetic lambda$init$2(Landroid/view/View;)V
    .registers 4

    .line 223
    new-instance p1, Lcom/venter/hopweb/u/add/AddScript;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v1, v1, Lcom/venter/hopweb/u/Vers;->OaAddJS:[[Ljava/lang/Object;

    invoke-direct {p1, v0, v1}, Lcom/venter/hopweb/u/add/AddScript;-><init>(Landroid/content/Context;[[Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$init$3(Landroid/view/View;)V
    .registers 8

    .line 260
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 261
    iget-object v0, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f100063

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 262
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 263
    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 264
    new-instance v1, Lcom/venter/hopweb/w/base/StyleLayout;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/venter/hopweb/w/base/StyleLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, 0x0

    .line 265
    invoke-virtual {v1, v4, v2, v3, v2}, Lcom/venter/hopweb/w/base/StyleLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 266
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 267
    iget-object v2, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 268
    iget-object v0, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    new-instance v2, Lcom/venter/hopweb/w/CharsAdder$5;

    invoke-direct {v2, p0, v1}, Lcom/venter/hopweb/w/CharsAdder$5;-><init>(Lcom/venter/hopweb/w/CharsAdder;Lcom/venter/hopweb/w/base/StyleLayout;)V

    const v1, 0x7f100158

    invoke-virtual {v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 275
    invoke-virtual {p1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private synthetic lambda$init$4(Landroid/widget/HorizontalScrollView;Landroid/view/View;Landroid/view/View;)V
    .registers 6

    .line 352
    check-cast p3, Lcom/venter/hopweb/w/CharsAdder$CharButton;

    invoke-virtual {p1}, Landroid/widget/HorizontalScrollView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_14

    .line 353
    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0502d9

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    goto :goto_1a

    :cond_14
    const-string v0, "#335FFF"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    .line 352
    :goto_1a
    invoke-virtual {p3, v0}, Lcom/venter/hopweb/w/CharsAdder$CharButton;->setTextColor(I)V

    .line 354
    invoke-virtual {p1}, Landroid/widget/HorizontalScrollView;->getVisibility()I

    move-result p3

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-nez p3, :cond_28

    move p3, v0

    goto :goto_29

    :cond_28
    move p3, v1

    :goto_29
    invoke-virtual {p1, p3}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 356
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_33

    goto :goto_34

    :cond_33
    move v0, v1

    :goto_34
    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$init$5(Landroid/view/View;)V
    .registers 2

    .line 361
    sget-object p0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    const-string v0, "    "

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/Editor;->insert(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$init$6([Ljava/lang/String;ILandroid/view/View;)V
    .registers 10

    const/4 p2, 0x6

    new-array v0, p2, [[Ljava/lang/String;

    const-string/jumbo v1, "{"

    const-string/jumbo v2, "{}"

    .line 366
    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "("

    const-string v3, "()"

    filled-new-array {v1, v3}, [Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "["

    const-string v4, "[]"

    filled-new-array {v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const-string v1, "\""

    const-string v4, "\"\""

    filled-new-array {v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x3

    aput-object v1, v0, v4

    const-string v1, "\'"

    const-string v4, "\'\'"

    filled-new-array {v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x4

    aput-object v1, v0, v4

    const-string v1, "`"

    const-string v4, "``"

    filled-new-array {v1, v4}, [Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x5

    aput-object v1, v0, v4

    move v1, v2

    :goto_48
    if-ge v1, p2, :cond_67

    .line 375
    aget-object v4, v0, v1

    .line 377
    aget-object v5, p0, p1

    aget-object v6, v4, v2

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_64

    .line 379
    sget-object p2, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    aget-object v0, v4, v3

    invoke-virtual {p2, v0}, Lcom/venter/hopweb/w/Editor;->insert(Ljava/lang/String;)V

    .line 380
    sget-object p2, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {p2}, Lcom/venter/hopweb/w/Editor;->moveCaretLeft()V

    move v2, v3

    goto :goto_67

    :cond_64
    add-int/lit8 v1, v1, 0x1

    goto :goto_48

    :cond_67
    :goto_67
    if-nez v2, :cond_70

    .line 387
    sget-object p2, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    aget-object p0, p0, p1

    invoke-virtual {p2, p0}, Lcom/venter/hopweb/w/Editor;->insert(Ljava/lang/String;)V

    :cond_70
    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder.AnonymousClass1 (com.venter.hopweb.w.CharsAdder$1)
.class Lcom/venter/hopweb/w/CharsAdder$1;
.super Ljava/lang/Object;
.source "CharsAdder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/w/CharsAdder;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/w/CharsAdder;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/w/CharsAdder;)V
    .registers 2

    .line 184
    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$1;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 189
    sget-object p1, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/venter/hopweb/w/Editor;->moveCursor(Z)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder.AnonymousClass2 (com.venter.hopweb.w.CharsAdder$2)
.class Lcom/venter/hopweb/w/CharsAdder$2;
.super Ljava/lang/Object;
.source "CharsAdder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/w/CharsAdder;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/w/CharsAdder;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/w/CharsAdder;)V
    .registers 2

    .line 192
    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$2;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 197
    sget-object p1, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/venter/hopweb/w/Editor;->moveCursor(Z)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder.AnonymousClass3 (com.venter.hopweb.w.CharsAdder$3)
.class Lcom/venter/hopweb/w/CharsAdder$3;
.super Ljava/lang/Object;
.source "CharsAdder.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/w/CharsAdder;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/w/CharsAdder;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/w/CharsAdder;)V
    .registers 2

    .line 210
    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$3;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 214
    new-instance p1, Lcom/venter/hopweb/u/add/AddCSS;

    iget-object p2, p0, Lcom/venter/hopweb/w/CharsAdder$3;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-virtual {p2}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object p2

    sget-object v0, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-direct {p1, p2, v0}, Lcom/venter/hopweb/u/add/AddCSS;-><init>(Landroid/content/Context;Lcom/venter/hopweb/w/Editor;)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder.AnonymousClass4 (com.venter.hopweb.w.CharsAdder$4)
.class Lcom/venter/hopweb/w/CharsAdder$4;
.super Ljava/lang/Object;
.source "CharsAdder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/w/CharsAdder;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/w/CharsAdder;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/w/CharsAdder;)V
    .registers 2

    .line 227
    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$4;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 232
    iget-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$4;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    .line 233
    invoke-virtual {p1}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->with(Landroid/content/Context;)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    const v0, 0x7f1000aa

    .line 234
    invoke-virtual {p1, v0}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->setTitle(I)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    const/4 v0, -0x1

    .line 235
    invoke-virtual {p1, v0}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->initialColor(I)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    sget-object v0, Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;->CIRCLE:Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;

    .line 236
    invoke-virtual {p1, v0}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->wheelType(Lcom/flask/colorpicker/ColorPickerView$WHEEL_TYPE;)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    const/16 v0, 0xc

    .line 237
    invoke-virtual {p1, v0}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->density(I)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    .line 238
    invoke-virtual {p1}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->lightnessSliderOnly()Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    new-instance v0, Lcom/venter/hopweb/w/CharsAdder$4$2;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/w/CharsAdder$4$2;-><init>(Lcom/venter/hopweb/w/CharsAdder$4;)V

    .line 239
    invoke-virtual {p1, v0}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->setOnColorSelectedListener(Lcom/flask/colorpicker/OnColorSelectedListener;)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    new-instance v0, Lcom/venter/hopweb/w/CharsAdder$4$1;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/w/CharsAdder$4$1;-><init>(Lcom/venter/hopweb/w/CharsAdder$4;)V

    const v1, 0x104000a

    .line 245
    invoke-virtual {p1, v1, v0}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->setPositiveButton(ILcom/flask/colorpicker/builder/ColorPickerClickListener;)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    .line 252
    invoke-virtual {p1, v0, v1}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;

    move-result-object p1

    .line 253
    invoke-virtual {p1}, Lcom/flask/colorpicker/builder/ColorPickerDialogBuilder;->build()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 254
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder.AnonymousClass4.AnonymousClass1 (com.venter.hopweb.w.CharsAdder$4$1)
.class Lcom/venter/hopweb/w/CharsAdder$4$1;
.super Ljava/lang/Object;
.source "CharsAdder.java"

# interfaces
.implements Lcom/flask/colorpicker/builder/ColorPickerClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/w/CharsAdder$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/venter/hopweb/w/CharsAdder$4;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/w/CharsAdder$4;)V
    .registers 2

    .line 245
    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$4$1;->this$1:Lcom/venter/hopweb/w/CharsAdder$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I[Ljava/lang/Integer;)V
    .registers 4

    const/4 p1, 0x1

    .line 248
    invoke-static {p2, p1}, Lcom/venter/hopweb/u/add/ChooseColor;->convertToRGB(IZ)Ljava/lang/String;

    move-result-object p1

    .line 249
    sget-object p2, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {p2, p1}, Lcom/venter/hopweb/w/Editor;->insert(Ljava/lang/String;)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder.AnonymousClass4.AnonymousClass2 (com.venter.hopweb.w.CharsAdder$4$2)
.class Lcom/venter/hopweb/w/CharsAdder$4$2;
.super Ljava/lang/Object;
.source "CharsAdder.java"

# interfaces
.implements Lcom/flask/colorpicker/OnColorSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/w/CharsAdder$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/venter/hopweb/w/CharsAdder$4;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/w/CharsAdder$4;)V
    .registers 2

    .line 239
    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$4$2;->this$1:Lcom/venter/hopweb/w/CharsAdder$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onColorSelected(I)V
    .registers 3

    const/4 v0, 0x1

    .line 242
    invoke-static {p1, v0}, Lcom/venter/hopweb/u/add/ChooseColor;->convertToRGB(IZ)Ljava/lang/String;

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder.AnonymousClass5 (com.venter.hopweb.w.CharsAdder$5)
.class Lcom/venter/hopweb/w/CharsAdder$5;
.super Ljava/lang/Object;
.source "CharsAdder.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/w/CharsAdder;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/w/CharsAdder;

.field final synthetic val$Sl:Lcom/venter/hopweb/w/base/StyleLayout;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/w/CharsAdder;Lcom/venter/hopweb/w/base/StyleLayout;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 268
    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$5;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    iput-object p2, p0, Lcom/venter/hopweb/w/CharsAdder$5;->val$Sl:Lcom/venter/hopweb/w/base/StyleLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 272
    sget-object p1, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    iget-object p2, p0, Lcom/venter/hopweb/w/CharsAdder$5;->val$Sl:Lcom/venter/hopweb/w/base/StyleLayout;

    iget-object p2, p2, Lcom/venter/hopweb/w/base/StyleLayout;->Acet:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/w/Editor;->insert(Ljava/lang/String;)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder.AnonymousClass6 (com.venter.hopweb.w.CharsAdder$6)
.class Lcom/venter/hopweb/w/CharsAdder$6;
.super Ljava/lang/Object;
.source "CharsAdder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/w/CharsAdder;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/w/CharsAdder;


# direct methods
.method public static synthetic $r8$lambda$66bLYgcD5Sc3i2FoPtp7fJm0e44(Lcom/venter/hopweb/w/CharsAdder$6;Lcom/venter/filepicker/FilePicker;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/venter/hopweb/w/CharsAdder$6;->lambda$onClick$3(Lcom/venter/filepicker/FilePicker;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7-3qPTKC00JFZCFCzOc0jdktN_w(Lcom/venter/hopweb/w/CharsAdder$6;Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/venter/hopweb/w/CharsAdder$6;->lambda$onClick$0(Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    return-void
.end method

.method public static synthetic $r8$lambda$IQTNn7oxqoKXmHpAbbRqHItg0v0(Lcom/venter/hopweb/w/CharsAdder$6;Lcom/venter/filepicker/FilePicker;Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;I)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Lcom/venter/hopweb/w/CharsAdder$6;->lambda$onClick$1(Lcom/venter/filepicker/FilePicker;Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method constructor <init>(Lcom/venter/hopweb/w/CharsAdder;)V
    .registers 2

    .line 277
    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$6;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onClick$0(Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 10

    .line 303
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 304
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4a

    .line 306
    iget-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$6;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-virtual {p1}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f1001f0

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void

    .line 309
    :cond_4a
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_5d

    .line 311
    iget-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$6;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-virtual {p1}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f100130

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->toast(Landroid/content/Context;I)V

    return-void

    .line 314
    :cond_5d
    invoke-virtual {p3}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 315
    invoke-virtual {p2}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 318
    :try_start_63
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->copyFile(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_6e} :catch_99

    .line 325
    invoke-virtual {p4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lcom/venter/hopweb/ExplorerManager;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    iget-object p2, p2, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_85

    .line 327
    sget-object p1, Lcom/venter/hopweb/ExplorerManager;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerView;->refresh()V

    .line 329
    :cond_85
    sget-object p1, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->getRelativePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 330
    sget-object p2, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {p2, p1}, Lcom/venter/hopweb/w/Editor;->insert(Ljava/lang/String;)V

    return-void

    :catch_99
    move-exception p1

    .line 322
    iget-object p2, p0, Lcom/venter/hopweb/w/CharsAdder$6;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-virtual {p2}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/venter/hopweb/u/Utils;->showError(Landroid/content/Context;Ljava/lang/Exception;)V

    return-void
.end method

.method private synthetic lambda$onClick$1(Lcom/venter/filepicker/FilePicker;Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;I)V
    .registers 6

    .line 297
    new-instance p4, Lcom/venter/filepicker/FilePicker;

    iget-object p5, p0, Lcom/venter/hopweb/w/CharsAdder$6;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-virtual {p5}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object p5

    invoke-virtual {p1}, Lcom/venter/filepicker/FilePicker;->isNightTheme()Z

    move-result p1

    invoke-direct {p4, p5, p1}, Lcom/venter/filepicker/FilePicker;-><init>(Landroid/content/Context;Z)V

    const/4 p1, 0x1

    .line 298
    invoke-virtual {p4, p1}, Lcom/venter/filepicker/FilePicker;->setForPickingFolder(Z)V

    .line 299
    iget-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$6;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    .line 300
    invoke-virtual {p1}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object p1

    const p5, 0x7f100286

    invoke-virtual {p1, p5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 299
    invoke-virtual {p4, p1}, Lcom/venter/filepicker/FilePicker;->setDialogTitle(Ljava/lang/String;)V

    .line 301
    sget-object p1, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {p4, p1}, Lcom/venter/filepicker/FilePicker;->setHomeFolder(Ljava/io/File;)V

    .line 302
    new-instance p1, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0, p2, p3}, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda2;-><init>(Lcom/venter/hopweb/w/CharsAdder$6;Ljava/io/File;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {p4, p1}, Lcom/venter/filepicker/FilePicker;->setOnSelectedListener(Lcom/venter/filepicker/OnSelectedListener;)V

    .line 332
    invoke-virtual {p4}, Lcom/venter/filepicker/FilePicker;->show()V

    return-void
.end method

.method static synthetic lambda$onClick$2(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 335
    invoke-virtual {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 336
    sget-object p0, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/venter/hopweb/u/Utils;->getRelativePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 337
    sget-object p1, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {p1, p0}, Lcom/venter/hopweb/w/Editor;->insert(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onClick$3(Lcom/venter/filepicker/FilePicker;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 7

    .line 286
    invoke-virtual {p3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/venter/hopweb/ExplorerManager;->projectFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 288
    invoke-virtual {p2}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 289
    sget-object p1, Lcom/venter/hopweb/EditorManager;->nowEditingFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->getRelativePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 290
    sget-object p2, Lcom/venter/hopweb/EditorManager;->nowEditor:Lcom/venter/hopweb/w/Editor;

    invoke-virtual {p2, p1}, Lcom/venter/hopweb/w/Editor;->insert(Ljava/lang/String;)V

    goto :goto_68

    .line 294
    :cond_3a
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    iget-object v1, p0, Lcom/venter/hopweb/w/CharsAdder$6;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-virtual {v1}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 295
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f100114

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, p3, p2}, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/w/CharsAdder$6;Lcom/venter/filepicker/FilePicker;Ljava/io/File;Landroidx/appcompat/app/AlertDialog;)V

    const p1, 0x104000a

    .line 296
    invoke-virtual {v1, p1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda1;

    invoke-direct {v1, p2, p3}, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda1;-><init>(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    const p2, 0x7f1000f7

    .line 334
    invoke-virtual {p1, p2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 339
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    :goto_68
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 282
    new-instance p1, Lcom/venter/filepicker/FilePicker;

    iget-object v0, p0, Lcom/venter/hopweb/w/CharsAdder$6;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-virtual {v0}, Lcom/venter/hopweb/w/CharsAdder;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/venter/hopweb/EditorManager;->activity:Lcom/venter/hopweb/EditorActivity;

    iget-boolean v1, v1, Lcom/venter/hopweb/EditorActivity;->isNightMode:Z

    invoke-direct {p1, v0, v1}, Lcom/venter/filepicker/FilePicker;-><init>(Landroid/content/Context;Z)V

    const/4 v0, 0x0

    .line 283
    invoke-virtual {p1, v0}, Lcom/venter/filepicker/FilePicker;->setForPickingFolder(Z)V

    .line 284
    sget-object v0, Lcom/venter/hopweb/ExplorerManager;->explorerView:Lcom/venter/hopweb/explorer/ExplorerView;

    iget-object v0, v0, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    invoke-virtual {p1, v0}, Lcom/venter/filepicker/FilePicker;->setHomeFolder(Ljava/io/File;)V

    .line 285
    new-instance v0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda3;-><init>(Lcom/venter/hopweb/w/CharsAdder$6;Lcom/venter/filepicker/FilePicker;)V

    invoke-virtual {p1, v0}, Lcom/venter/filepicker/FilePicker;->setOnSelectedListener(Lcom/venter/filepicker/OnSelectedListener;)V

    .line 342
    invoke-virtual {p1}, Lcom/venter/filepicker/FilePicker;->show()V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder$6$$ExternalSyntheticLambda0 (com.venter.hopweb.w.CharsAdder$6$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/w/CharsAdder$6;

.field public final synthetic f$1:Lcom/venter/filepicker/FilePicker;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/w/CharsAdder$6;Lcom/venter/filepicker/FilePicker;Ljava/io/File;Landroidx/appcompat/app/AlertDialog;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/w/CharsAdder$6;

    iput-object p2, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda0;->f$1:Lcom/venter/filepicker/FilePicker;

    iput-object p3, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda0;->f$2:Ljava/io/File;

    iput-object p4, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda0;->f$3:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 9

    iget-object v0, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/w/CharsAdder$6;

    iget-object v1, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda0;->f$1:Lcom/venter/filepicker/FilePicker;

    iget-object v2, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda0;->f$2:Ljava/io/File;

    iget-object v3, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda0;->f$3:Landroidx/appcompat/app/AlertDialog;

    move-object v4, p1

    move v5, p2

    invoke-static/range {v0 .. v5}, Lcom/venter/hopweb/w/CharsAdder$6;->$r8$lambda$IQTNn7oxqoKXmHpAbbRqHItg0v0(Lcom/venter/hopweb/w/CharsAdder$6;Lcom/venter/filepicker/FilePicker;Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder$6$$ExternalSyntheticLambda1 (com.venter.hopweb.w.CharsAdder$6$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroidx/appcompat/app/AlertDialog;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda1;->f$0:Landroidx/appcompat/app/AlertDialog;

    iput-object p2, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda1;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda1;->f$0:Landroidx/appcompat/app/AlertDialog;

    iget-object v1, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda1;->f$1:Ljava/io/File;

    invoke-static {v0, v1, p1, p2}, Lcom/venter/hopweb/w/CharsAdder$6;->lambda$onClick$2(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder$6$$ExternalSyntheticLambda2 (com.venter.hopweb.w.CharsAdder$6$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/venter/filepicker/OnSelectedListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/w/CharsAdder$6;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/w/CharsAdder$6;Ljava/io/File;Landroidx/appcompat/app/AlertDialog;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/w/CharsAdder$6;

    iput-object p2, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda2;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda2;->f$2:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 6

    iget-object v0, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/w/CharsAdder$6;

    iget-object v1, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda2;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda2;->f$2:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/venter/hopweb/w/CharsAdder$6;->$r8$lambda$7-3qPTKC00JFZCFCzOc0jdktN_w(Lcom/venter/hopweb/w/CharsAdder$6;Ljava/io/File;Landroidx/appcompat/app/AlertDialog;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder$6$$ExternalSyntheticLambda3 (com.venter.hopweb.w.CharsAdder$6$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/venter/filepicker/OnSelectedListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/w/CharsAdder$6;

.field public final synthetic f$1:Lcom/venter/filepicker/FilePicker;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/w/CharsAdder$6;Lcom/venter/filepicker/FilePicker;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/w/CharsAdder$6;

    iput-object p2, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda3;->f$1:Lcom/venter/filepicker/FilePicker;

    return-void
.end method


# virtual methods
.method public final run(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/w/CharsAdder$6;

    iget-object v1, p0, Lcom/venter/hopweb/w/CharsAdder$6$$ExternalSyntheticLambda3;->f$1:Lcom/venter/filepicker/FilePicker;

    invoke-static {v0, v1, p1, p2}, Lcom/venter/hopweb/w/CharsAdder$6;->$r8$lambda$66bLYgcD5Sc3i2FoPtp7fJm0e44(Lcom/venter/hopweb/w/CharsAdder$6;Lcom/venter/filepicker/FilePicker;Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder.CharButton (com.venter.hopweb.w.CharsAdder$CharButton)
.class Lcom/venter/hopweb/w/CharsAdder$CharButton;
.super Landroidx/appcompat/widget/AppCompatTextView;
.source "CharsAdder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/w/CharsAdder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CharButton"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/w/CharsAdder;


# direct methods
.method public constructor <init>(Lcom/venter/hopweb/w/CharsAdder;Landroid/content/Context;)V
    .registers 4

    .line 398
    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$CharButton;->this$0:Lcom/venter/hopweb/w/CharsAdder;

    .line 399
    invoke-direct {p0, p2}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V

    const p1, 0x7f070135

    .line 400
    invoke-static {p2, p1}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/CharsAdder$CharButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 401
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder$CharButton;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 v0, 0x42340000    # 45.0f

    invoke-static {p2, v0}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result p2

    const/4 v0, -0x2

    invoke-direct {p1, v0, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/CharsAdder$CharButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 402
    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder$CharButton;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x41400000    # 12.0f

    invoke-static {p1, p2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder$CharButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result p2

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2, v0}, Lcom/venter/hopweb/w/CharsAdder$CharButton;->setPadding(IIII)V

    const/high16 p1, 0x41800000    # 16.0f

    .line 403
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/CharsAdder$CharButton;->setTextSize(F)V

    const/16 p1, 0x11

    .line 404
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/CharsAdder$CharButton;->setGravity(I)V

    .line 405
    invoke-virtual {p0}, Lcom/venter/hopweb/w/CharsAdder$CharButton;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f05001c

    invoke-static {p1, p2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/CharsAdder$CharButton;->setTextColor(I)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda0 (com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/w/CharsAdder;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/w/CharsAdder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/w/CharsAdder;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-static {v0, p1}, Lcom/venter/hopweb/w/CharsAdder;->$r8$lambda$YSibN7dzKw9G18Ar0HaY7EurOVI(Lcom/venter/hopweb/w/CharsAdder;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda1 (com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/w/CharsAdder;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/w/CharsAdder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/w/CharsAdder;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-static {v0, p1}, Lcom/venter/hopweb/w/CharsAdder;->$r8$lambda$uD0D8j8sOtiylzSrVesDZr903NY(Lcom/venter/hopweb/w/CharsAdder;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda2 (com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/w/CharsAdder;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/w/CharsAdder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/w/CharsAdder;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-static {v0, p1}, Lcom/venter/hopweb/w/CharsAdder;->$r8$lambda$ZIR1MQjY2uMIa2M5xKwqR73Tpyg(Lcom/venter/hopweb/w/CharsAdder;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda3 (com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/w/CharsAdder;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/w/CharsAdder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/w/CharsAdder;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/w/CharsAdder;

    invoke-static {v0, p1}, Lcom/venter/hopweb/w/CharsAdder;->$r8$lambda$5MFkzz_Vo0IQWx3VtkrXkQzPL20(Lcom/venter/hopweb/w/CharsAdder;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda4 (com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/w/CharsAdder;

.field public final synthetic f$1:Landroid/widget/HorizontalScrollView;

.field public final synthetic f$2:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/w/CharsAdder;Landroid/widget/HorizontalScrollView;Landroid/view/View;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/w/CharsAdder;

    iput-object p2, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda4;->f$1:Landroid/widget/HorizontalScrollView;

    iput-object p3, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda4;->f$2:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/w/CharsAdder;

    iget-object v1, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda4;->f$1:Landroid/widget/HorizontalScrollView;

    iget-object v2, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda4;->f$2:Landroid/view/View;

    invoke-static {v0, v1, v2, p1}, Lcom/venter/hopweb/w/CharsAdder;->$r8$lambda$aIwX0OBSeWLtr8XSI40fe2VLHT4(Lcom/venter/hopweb/w/CharsAdder;Landroid/widget/HorizontalScrollView;Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda5 (com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 2

    invoke-static {p1}, Lcom/venter/hopweb/w/CharsAdder;->lambda$init$5(Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda6 (com.venter.hopweb.w.CharsAdder$$ExternalSyntheticLambda6)
.class public final synthetic Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:[Ljava/lang/String;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>([Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda6;->f$0:[Ljava/lang/String;

    iput p2, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda6;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda6;->f$0:[Ljava/lang/String;

    iget v1, p0, Lcom/venter/hopweb/w/CharsAdder$$ExternalSyntheticLambda6;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/w/CharsAdder;->lambda$init$6([Ljava/lang/String;ILandroid/view/View;)V

    return-void
.end method
