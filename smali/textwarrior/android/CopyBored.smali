###### Class textwarrior.android.CopyBored (textwarrior.android.CopyBored)
.class public Ltextwarrior/android/CopyBored;
.super Landroid/widget/LinearLayout;
.source "CopyBored.java"


# instance fields
.field ctx:Landroid/content/Context;

.field textField:Ltextwarrior/android/FreeScrollingTextField;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 3

    .line 24
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 25
    iput-object p1, p0, Ltextwarrior/android/CopyBored;->ctx:Landroid/content/Context;

    .line 26
    iput-object p2, p0, Ltextwarrior/android/CopyBored;->textField:Ltextwarrior/android/FreeScrollingTextField;

    .line 27
    invoke-direct {p0}, Ltextwarrior/android/CopyBored;->init()V

    return-void
.end method

.method public static dp2px(Landroid/content/Context;F)I
    .registers 2

    .line 151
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

.method private init()V
    .registers 12

    .line 32
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0}, Ltextwarrior/android/CopyBored;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    .line 33
    invoke-virtual {p0, v0}, Ltextwarrior/android/CopyBored;->setOrientation(I)V

    const/16 v0, 0x11

    .line 34
    invoke-virtual {p0, v0}, Ltextwarrior/android/CopyBored;->setGravity(I)V

    .line 35
    iget-object v0, p0, Ltextwarrior/android/CopyBored;->ctx:Landroid/content/Context;

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {v0, v1}, Ltextwarrior/android/CopyBored;->dp2px(Landroid/content/Context;F)I

    move-result v3

    iget-object v0, p0, Ltextwarrior/android/CopyBored;->ctx:Landroid/content/Context;

    invoke-static {v0, v1}, Ltextwarrior/android/CopyBored;->dp2px(Landroid/content/Context;F)I

    move-result v4

    iget-object v0, p0, Ltextwarrior/android/CopyBored;->textField:Ltextwarrior/android/FreeScrollingTextField;

    iget-boolean v5, v0, Ltextwarrior/android/FreeScrollingTextField;->isDark:Z

    new-instance v6, Ltextwarrior/android/CopyBored$1;

    invoke-direct {v6, p0}, Ltextwarrior/android/CopyBored$1;-><init>(Ltextwarrior/android/CopyBored;)V

    new-instance v7, Ltextwarrior/android/CopyBored$2;

    invoke-direct {v7, p0}, Ltextwarrior/android/CopyBored$2;-><init>(Ltextwarrior/android/CopyBored;)V

    new-instance v8, Ltextwarrior/android/CopyBored$3;

    invoke-direct {v8, p0}, Ltextwarrior/android/CopyBored$3;-><init>(Ltextwarrior/android/CopyBored;)V

    new-instance v9, Ltextwarrior/android/CopyBored$4;

    invoke-direct {v9, p0}, Ltextwarrior/android/CopyBored$4;-><init>(Ltextwarrior/android/CopyBored;)V

    new-instance v10, Ltextwarrior/android/CopyBored$5;

    invoke-direct {v10, p0}, Ltextwarrior/android/CopyBored$5;-><init>(Ltextwarrior/android/CopyBored;)V

    move-object v2, p0

    invoke-virtual/range {v2 .. v10}, Ltextwarrior/android/CopyBored;->click(IIZLandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public click(IIZLandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)V
    .registers 16

    .line 89
    invoke-virtual {p0}, Ltextwarrior/android/CopyBored;->removeAllViews()V

    .line 90
    iget-object v0, p0, Ltextwarrior/android/CopyBored;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    const/4 v1, 0x4

    new-array v1, v1, [I

    fill-array-data v1, :array_130

    invoke-virtual {v0, v1}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v0

    const/4 v1, 0x0

    .line 98
    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, -0x1

    const/high16 v3, -0x1000000

    if-eqz p3, :cond_1f

    move v4, v2

    goto :goto_20

    :cond_1f
    move v4, v3

    .line 99
    :goto_20
    invoke-virtual {v1, v4}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 100
    new-instance v4, Landroid/widget/ImageButton;

    iget-object v5, p0, Ltextwarrior/android/CopyBored;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 101
    invoke-virtual {p0}, Ltextwarrior/android/CopyBored;->getContext()Landroid/content/Context;

    move-result-object v5

    sget v6, Lcom/venter/codeeditor/R$drawable;->ripple_dark:I

    invoke-static {v5, v6}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 102
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    invoke-virtual {v4, p4}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    sget-object p4, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, p4}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 105
    invoke-virtual {v4, v1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 106
    invoke-virtual {p0, v4}, Ltextwarrior/android/CopyBored;->addView(Landroid/view/View;)V

    const/4 p4, 0x1

    .line 108
    invoke-virtual {v0, p4}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    if-eqz p3, :cond_56

    move v1, v2

    goto :goto_57

    :cond_56
    move v1, v3

    .line 109
    :goto_57
    invoke-virtual {p4, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 110
    new-instance v1, Landroid/widget/ImageButton;

    iget-object v4, p0, Ltextwarrior/android/CopyBored;->ctx:Landroid/content/Context;

    invoke-direct {v1, v4}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 111
    invoke-virtual {p0}, Ltextwarrior/android/CopyBored;->getContext()Landroid/content/Context;

    move-result-object v4

    sget v5, Lcom/venter/codeeditor/R$drawable;->ripple_dark:I

    invoke-static {v4, v5}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 112
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    invoke-virtual {v1, p5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 114
    sget-object p5, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, p5}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 115
    invoke-virtual {v1, p4}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 116
    invoke-virtual {p0, v1}, Ltextwarrior/android/CopyBored;->addView(Landroid/view/View;)V

    const/4 p4, 0x2

    .line 118
    invoke-virtual {v0, p4}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    if-eqz p3, :cond_8d

    move p5, v2

    goto :goto_8e

    :cond_8d
    move p5, v3

    .line 119
    :goto_8e
    invoke-virtual {p4, p5}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 120
    new-instance p5, Landroid/widget/ImageButton;

    iget-object v1, p0, Ltextwarrior/android/CopyBored;->ctx:Landroid/content/Context;

    invoke-direct {p5, v1}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 121
    invoke-virtual {p0}, Ltextwarrior/android/CopyBored;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v4, Lcom/venter/codeeditor/R$drawable;->ripple_dark:I

    invoke-static {v1, v4}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p5, v1}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 122
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p5, v1}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    invoke-virtual {p5, p6}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 124
    sget-object p6, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p5, p6}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 125
    invoke-virtual {p5, p4}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 126
    invoke-virtual {p0, p5}, Ltextwarrior/android/CopyBored;->addView(Landroid/view/View;)V

    const/4 p4, 0x3

    .line 128
    invoke-virtual {v0, p4}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    if-eqz p3, :cond_c4

    move p5, v2

    goto :goto_c5

    :cond_c4
    move p5, v3

    .line 129
    :goto_c5
    invoke-virtual {p4, p5}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 130
    new-instance p5, Landroid/widget/ImageButton;

    iget-object p6, p0, Ltextwarrior/android/CopyBored;->ctx:Landroid/content/Context;

    invoke-direct {p5, p6}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 131
    invoke-virtual {p0}, Ltextwarrior/android/CopyBored;->getContext()Landroid/content/Context;

    move-result-object p6

    sget v1, Lcom/venter/codeeditor/R$drawable;->ripple_dark:I

    invoke-static {p6, v1}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p6

    invoke-virtual {p5, p6}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 132
    new-instance p6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p6, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p5, p6}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    invoke-virtual {p5, p7}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 134
    sget-object p6, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p5, p6}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 135
    invoke-virtual {p5, p4}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 136
    invoke-virtual {p0, p5}, Ltextwarrior/android/CopyBored;->addView(Landroid/view/View;)V

    .line 138
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 140
    iget-object p4, p0, Ltextwarrior/android/CopyBored;->ctx:Landroid/content/Context;

    sget p5, Lcom/venter/codeeditor/R$drawable;->select_line:I

    invoke-static {p4, p5}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    if-eqz p3, :cond_100

    goto :goto_101

    :cond_100
    move v2, v3

    .line 141
    :goto_101
    invoke-virtual {p4, v2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 142
    new-instance p3, Landroid/widget/ImageButton;

    iget-object p5, p0, Ltextwarrior/android/CopyBored;->ctx:Landroid/content/Context;

    invoke-direct {p3, p5}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 143
    invoke-virtual {p0}, Ltextwarrior/android/CopyBored;->getContext()Landroid/content/Context;

    move-result-object p5

    sget p6, Lcom/venter/codeeditor/R$drawable;->ripple_dark:I

    invoke-static {p5, p6}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p5

    invoke-virtual {p3, p5}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 144
    new-instance p5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p5, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, p5}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    invoke-virtual {p3, p8}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 146
    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 147
    invoke-virtual {p3, p4}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 148
    invoke-virtual {p0, p3}, Ltextwarrior/android/CopyBored;->addView(Landroid/view/View;)V

    return-void

    nop

    :array_130
    .array-data 4
        0x101037e
        0x1010311
        0x1010312
        0x1010313
    .end array-data
.end method

###### Class textwarrior.android.CopyBored.AnonymousClass1 (textwarrior.android.CopyBored$1)
.class Ltextwarrior/android/CopyBored$1;
.super Ljava/lang/Object;
.source "CopyBored.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltextwarrior/android/CopyBored;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/android/CopyBored;


# direct methods
.method constructor <init>(Ltextwarrior/android/CopyBored;)V
    .registers 2

    .line 36
    iput-object p1, p0, Ltextwarrior/android/CopyBored$1;->this$0:Ltextwarrior/android/CopyBored;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 41
    iget-object p1, p0, Ltextwarrior/android/CopyBored$1;->this$0:Ltextwarrior/android/CopyBored;

    iget-object p1, p1, Ltextwarrior/android/CopyBored;->textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->selectAll()V

    return-void
.end method

###### Class textwarrior.android.CopyBored.AnonymousClass2 (textwarrior.android.CopyBored$2)
.class Ltextwarrior/android/CopyBored$2;
.super Ljava/lang/Object;
.source "CopyBored.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltextwarrior/android/CopyBored;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/android/CopyBored;


# direct methods
.method constructor <init>(Ltextwarrior/android/CopyBored;)V
    .registers 2

    .line 44
    iput-object p1, p0, Ltextwarrior/android/CopyBored$2;->this$0:Ltextwarrior/android/CopyBored;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 49
    iget-object p1, p0, Ltextwarrior/android/CopyBored$2;->this$0:Ltextwarrior/android/CopyBored;

    iget-object p1, p1, Ltextwarrior/android/CopyBored;->textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->cut()V

    return-void
.end method

###### Class textwarrior.android.CopyBored.AnonymousClass3 (textwarrior.android.CopyBored$3)
.class Ltextwarrior/android/CopyBored$3;
.super Ljava/lang/Object;
.source "CopyBored.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltextwarrior/android/CopyBored;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/android/CopyBored;


# direct methods
.method constructor <init>(Ltextwarrior/android/CopyBored;)V
    .registers 2

    .line 52
    iput-object p1, p0, Ltextwarrior/android/CopyBored$3;->this$0:Ltextwarrior/android/CopyBored;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 57
    iget-object p1, p0, Ltextwarrior/android/CopyBored$3;->this$0:Ltextwarrior/android/CopyBored;

    iget-object p1, p1, Ltextwarrior/android/CopyBored;->textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->copy()V

    return-void
.end method

###### Class textwarrior.android.CopyBored.AnonymousClass4 (textwarrior.android.CopyBored$4)
.class Ltextwarrior/android/CopyBored$4;
.super Ljava/lang/Object;
.source "CopyBored.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltextwarrior/android/CopyBored;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/android/CopyBored;


# direct methods
.method constructor <init>(Ltextwarrior/android/CopyBored;)V
    .registers 2

    .line 60
    iput-object p1, p0, Ltextwarrior/android/CopyBored$4;->this$0:Ltextwarrior/android/CopyBored;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 65
    iget-object p1, p0, Ltextwarrior/android/CopyBored$4;->this$0:Ltextwarrior/android/CopyBored;

    iget-object p1, p1, Ltextwarrior/android/CopyBored;->textField:Ltextwarrior/android/FreeScrollingTextField;

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->paste()V

    return-void
.end method

###### Class textwarrior.android.CopyBored.AnonymousClass5 (textwarrior.android.CopyBored$5)
.class Ltextwarrior/android/CopyBored$5;
.super Ljava/lang/Object;
.source "CopyBored.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltextwarrior/android/CopyBored;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ltextwarrior/android/CopyBored;


# direct methods
.method constructor <init>(Ltextwarrior/android/CopyBored;)V
    .registers 2

    .line 68
    iput-object p1, p0, Ltextwarrior/android/CopyBored$5;->this$0:Ltextwarrior/android/CopyBored;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 8

    .line 73
    iget-object p1, p0, Ltextwarrior/android/CopyBored$5;->this$0:Ltextwarrior/android/CopyBored;

    iget-object p1, p1, Ltextwarrior/android/CopyBored;->textField:Ltextwarrior/android/FreeScrollingTextField;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v0, p0, Ltextwarrior/android/CopyBored$5;->this$0:Ltextwarrior/android/CopyBored;

    iget-object v0, v0, Ltextwarrior/android/CopyBored;->textField:Ltextwarrior/android/FreeScrollingTextField;

    iget v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_selectionAnchor:I

    invoke-virtual {p1, v0}, Ltextwarrior/common/DocumentProvider;->findLineNumber(I)I

    move-result p1

    .line 74
    iget-object v0, p0, Ltextwarrior/android/CopyBored$5;->this$0:Ltextwarrior/android/CopyBored;

    iget-object v0, v0, Ltextwarrior/android/CopyBored;->textField:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v0, v0, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    iget-object v1, p0, Ltextwarrior/android/CopyBored$5;->this$0:Ltextwarrior/android/CopyBored;

    iget-object v1, v1, Ltextwarrior/android/CopyBored;->textField:Ltextwarrior/android/FreeScrollingTextField;

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_selectionEdge:I

    invoke-virtual {v0, v1}, Ltextwarrior/common/DocumentProvider;->findLineNumber(I)I

    move-result v0

    .line 75
    iget-object v1, p0, Ltextwarrior/android/CopyBored$5;->this$0:Ltextwarrior/android/CopyBored;

    iget-object v1, v1, Ltextwarrior/android/CopyBored;->textField:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    invoke-virtual {v1, p1}, Ltextwarrior/common/DocumentProvider;->getLineOffset(I)I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_2c
    sub-int v4, v0, p1

    add-int/lit8 v4, v4, 0x1

    if-ge v2, v4, :cond_42

    .line 79
    iget-object v4, p0, Ltextwarrior/android/CopyBored$5;->this$0:Ltextwarrior/android/CopyBored;

    iget-object v4, v4, Ltextwarrior/android/CopyBored;->textField:Ltextwarrior/android/FreeScrollingTextField;

    iget-object v4, v4, Ltextwarrior/android/FreeScrollingTextField;->_hDoc:Ltextwarrior/common/DocumentProvider;

    add-int v5, p1, v2

    invoke-virtual {v4, v5}, Ltextwarrior/common/DocumentProvider;->getRowSize(I)I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_2c

    .line 82
    :cond_42
    iget-object p1, p0, Ltextwarrior/android/CopyBored$5;->this$0:Ltextwarrior/android/CopyBored;

    iget-object p1, p1, Ltextwarrior/android/CopyBored;->textField:Ltextwarrior/android/FreeScrollingTextField;

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {p1, v1, v3}, Ltextwarrior/android/FreeScrollingTextField;->setSelectionRange(II)V

    return-void
.end method
