###### Class textwarrior.android.AutoCompletePanel (textwarrior.android.AutoCompletePanel)
.class public Ltextwarrior/android/AutoCompletePanel;
.super Ljava/lang/Object;
.source "AutoCompletePanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltextwarrior/android/AutoCompletePanel$MyAdapter;,
        Ltextwarrior/android/AutoCompletePanel$AutoItem;
    }
.end annotation


# static fields
.field private static _globalLanguage:Ltextwarrior/common/Language;


# instance fields
.field private LjkhIndex:I

.field private _adapter:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

.field private _autoCompletePanel:Landroid/widget/PopupWindow;

.field private _constraint:Ljava/lang/CharSequence;

.field private _context:Landroid/content/Context;

.field private _filter:Landroid/widget/Filter;

.field private _height:I

.field private _textColor:I

.field private _textField:Ltextwarrior/android/FreeScrollingTextField;

.field private _verticalOffset:I

.field private gd:Landroid/graphics/drawable/GradientDrawable;

.field private oneTags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private vLv:Landroid/widget/ListView;

.field y:I


# direct methods
.method static bridge synthetic -$$Nest$fgetLjkhIndex(Ltextwarrior/android/AutoCompletePanel;)I
    .registers 1

    iget p0, p0, Ltextwarrior/android/AutoCompletePanel;->LjkhIndex:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fget_adapter(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/AutoCompletePanel$MyAdapter;
    .registers 1

    iget-object p0, p0, Ltextwarrior/android/AutoCompletePanel;->_adapter:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget_constraint(Ltextwarrior/android/AutoCompletePanel;)Ljava/lang/CharSequence;
    .registers 1

    iget-object p0, p0, Ltextwarrior/android/AutoCompletePanel;->_constraint:Ljava/lang/CharSequence;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fget_textColor(Ltextwarrior/android/AutoCompletePanel;)I
    .registers 1

    iget p0, p0, Ltextwarrior/android/AutoCompletePanel;->_textColor:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;
    .registers 1

    iget-object p0, p0, Ltextwarrior/android/AutoCompletePanel;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetoneTags(Ltextwarrior/android/AutoCompletePanel;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Ltextwarrior/android/AutoCompletePanel;->oneTags:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fput_constraint(Ltextwarrior/android/AutoCompletePanel;Ljava/lang/CharSequence;)V
    .registers 2

    iput-object p1, p0, Ltextwarrior/android/AutoCompletePanel;->_constraint:Ljava/lang/CharSequence;

    return-void
.end method

.method static bridge synthetic -$$Nest$msetHeight(Ltextwarrior/android/AutoCompletePanel;I)V
    .registers 2

    invoke-direct {p0, p1}, Ltextwarrior/android/AutoCompletePanel;->setHeight(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetVerticalOffset(Ltextwarrior/android/AutoCompletePanel;I)V
    .registers 2

    invoke-direct {p0, p1}, Ltextwarrior/android/AutoCompletePanel;->setVerticalOffset(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfget_globalLanguage()Ltextwarrior/common/Language;
    .registers 1

    sget-object v0, Ltextwarrior/android/AutoCompletePanel;->_globalLanguage:Ltextwarrior/common/Language;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 38
    invoke-static {}, Ltextwarrior/common/LanguageNonProg;->getInstance()Ltextwarrior/common/Language;

    move-result-object v0

    sput-object v0, Ltextwarrior/android/AutoCompletePanel;->_globalLanguage:Ltextwarrior/common/Language;

    return-void
.end method

.method public constructor <init>(Ltextwarrior/android/FreeScrollingTextField;)V
    .registers 5

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, -0x64

    .line 55
    iput v0, p0, Ltextwarrior/android/AutoCompletePanel;->LjkhIndex:I

    const/4 v0, 0x0

    .line 57
    iput v0, p0, Ltextwarrior/android/AutoCompletePanel;->y:I

    .line 60
    iput-object p1, p0, Ltextwarrior/android/AutoCompletePanel;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    .line 61
    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ltextwarrior/android/AutoCompletePanel;->_context:Landroid/content/Context;

    .line 62
    invoke-direct {p0}, Ltextwarrior/android/AutoCompletePanel;->initAutoCompletePanel()V

    .line 63
    iget-object v0, p1, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->FOREGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {v0, v1}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result v0

    iput v0, p0, Ltextwarrior/android/AutoCompletePanel;->_textColor:I

    .line 64
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Ltextwarrior/android/AutoCompletePanel;->gd:Landroid/graphics/drawable/GradientDrawable;

    const/4 v1, 0x1

    .line 65
    iget v2, p0, Ltextwarrior/android/AutoCompletePanel;->_textColor:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 66
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel;->gd:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 67
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel;->gd:Landroid/graphics/drawable/GradientDrawable;

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->_colorScheme:Ltextwarrior/common/ColorScheme;

    sget-object v1, Ltextwarrior/common/ColorScheme$Colorable;->BACKGROUND:Ltextwarrior/common/ColorScheme$Colorable;

    invoke-virtual {p1, v1}, Ltextwarrior/common/ColorScheme;->getColor(Ltextwarrior/common/ColorScheme$Colorable;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 68
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel;->_autoCompletePanel:Landroid/widget/PopupWindow;

    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel;->gd:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p1, v0}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public static dp2px(Landroid/content/Context;F)I
    .registers 2

    .line 549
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

.method public static declared-synchronized getLanguage()Ltextwarrior/common/Language;
    .registers 2

    const-class v0, Ltextwarrior/android/AutoCompletePanel;

    monitor-enter v0

    .line 303
    :try_start_3
    sget-object v1, Ltextwarrior/android/AutoCompletePanel;->_globalLanguage:Ltextwarrior/common/Language;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private initAutoCompletePanel()V
    .registers 31

    move-object/from16 v0, p0

    .line 72
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Ltextwarrior/android/AutoCompletePanel;->oneTags:Ljava/util/List;

    const-string v2, "br"

    .line 73
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    iget-object v1, v0, Ltextwarrior/android/AutoCompletePanel;->oneTags:Ljava/util/List;

    const-string v2, "hr"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    iget-object v1, v0, Ltextwarrior/android/AutoCompletePanel;->oneTags:Ljava/util/List;

    const-string v2, "img"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    iget-object v1, v0, Ltextwarrior/android/AutoCompletePanel;->oneTags:Ljava/util/List;

    const-string v2, "input"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 77
    iget-object v1, v0, Ltextwarrior/android/AutoCompletePanel;->oneTags:Ljava/util/List;

    const-string v2, "param"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 78
    iget-object v1, v0, Ltextwarrior/android/AutoCompletePanel;->oneTags:Ljava/util/List;

    const-string v2, "meta"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 79
    iget-object v1, v0, Ltextwarrior/android/AutoCompletePanel;->oneTags:Ljava/util/List;

    const-string v2, "link"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    iget-object v1, v0, Ltextwarrior/android/AutoCompletePanel;->oneTags:Ljava/util/List;

    const-string v2, "embed"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v1, 0xb

    new-array v2, v1, [[Ljava/lang/Object;

    const/4 v3, 0x3

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    .line 90
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v7, "function"

    aput-object v7, v4, v5

    const/4 v8, 0x1

    const-string v9, "function (){\n    \n}"

    aput-object v9, v4, v8

    const/4 v10, -0x2

    .line 83
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/4 v12, 0x2

    aput-object v11, v4, v12

    aput-object v4, v2, v5

    new-array v4, v3, [Ljava/lang/Object;

    const-string v13, "if"

    aput-object v13, v4, v5

    const-string v14, "if (){\n    \n}"

    aput-object v14, v4, v8

    const/16 v15, -0x9

    .line 84
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v4, v12

    aput-object v4, v2, v8

    new-array v4, v3, [Ljava/lang/Object;

    const-string v16, "else"

    aput-object v16, v4, v5

    const-string v17, "else{\n    \n}"

    aput-object v17, v4, v8

    aput-object v11, v4, v12

    aput-object v4, v2, v12

    new-array v4, v3, [Ljava/lang/Object;

    const-string v18, "while"

    aput-object v18, v4, v5

    const-string v19, "while(){\n    \n}"

    aput-object v19, v4, v8

    aput-object v15, v4, v12

    aput-object v4, v2, v3

    new-array v4, v3, [Ljava/lang/Object;

    const-string v19, "for"

    aput-object v19, v4, v5

    const-string v20, "for (){\n    \n}"

    aput-object v20, v4, v8

    aput-object v15, v4, v12

    const/16 v21, 0x4

    aput-object v4, v2, v21

    new-array v4, v3, [Ljava/lang/Object;

    const-string v22, "switch"

    aput-object v22, v4, v5

    const-string v23, "switch (){\n    \n}"

    aput-object v23, v4, v8

    aput-object v15, v4, v12

    const/16 v24, 0x5

    aput-object v4, v2, v24

    new-array v4, v3, [Ljava/lang/Object;

    const-string v25, "case"

    aput-object v25, v4, v5

    const-string v25, "case :"

    aput-object v25, v4, v8

    const/4 v10, -0x1

    .line 89
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    aput-object v26, v4, v12

    const/16 v27, 0x6

    aput-object v4, v2, v27

    new-array v4, v3, [Ljava/lang/Object;

    const-string v28, "default"

    aput-object v28, v4, v5

    const-string v28, "default:"

    aput-object v28, v4, v8

    aput-object v6, v4, v12

    const/16 v28, 0x7

    aput-object v4, v2, v28

    new-array v4, v3, [Ljava/lang/Object;

    const-string v28, "do"

    aput-object v28, v4, v5

    const-string v28, "do{\n    \n}\nwhile();"

    aput-object v28, v4, v8

    aput-object v11, v4, v12

    const/16 v28, 0x8

    aput-object v4, v2, v28

    new-array v4, v3, [Ljava/lang/Object;

    const-string v28, "break"

    aput-object v28, v4, v5

    const-string v28, "break;"

    aput-object v28, v4, v8

    aput-object v6, v4, v12

    const/16 v28, 0x9

    aput-object v4, v2, v28

    new-array v4, v3, [Ljava/lang/Object;

    const-string v28, "continue"

    aput-object v28, v4, v5

    const-string v28, "continue;"

    aput-object v28, v4, v8

    aput-object v6, v4, v12

    const/16 v28, 0xa

    aput-object v4, v2, v28

    const/16 v4, 0xf

    new-array v4, v4, [[Ljava/lang/Object;

    new-array v10, v3, [Ljava/lang/Object;

    const-string v29, "echo"

    aput-object v29, v10, v5

    const-string v29, "echo \"\";"

    aput-object v29, v10, v8

    aput-object v11, v10, v12

    aput-object v10, v4, v5

    new-array v10, v3, [Ljava/lang/Object;

    const-string v29, "print"

    aput-object v29, v10, v5

    const-string v29, "print \"\";"

    aput-object v29, v10, v8

    aput-object v11, v10, v12

    aput-object v10, v4, v8

    new-array v10, v3, [Ljava/lang/Object;

    aput-object v7, v10, v5

    aput-object v9, v10, v8

    aput-object v11, v10, v12

    aput-object v10, v4, v12

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v13, v7, v5

    aput-object v14, v7, v8

    aput-object v15, v7, v12

    aput-object v7, v4, v3

    new-array v7, v3, [Ljava/lang/Object;

    const-string v9, "elseif"

    aput-object v9, v7, v5

    const-string v9, "elseif (){\n    \n}"

    aput-object v9, v7, v8

    aput-object v15, v7, v12

    aput-object v7, v4, v21

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v16, v7, v5

    aput-object v17, v7, v8

    aput-object v11, v7, v12

    aput-object v7, v4, v24

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v18, v7, v5

    const-string v9, "while (){\n    \n}"

    aput-object v9, v7, v8

    aput-object v15, v7, v12

    aput-object v7, v4, v27

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v19, v7, v5

    aput-object v20, v7, v8

    aput-object v15, v7, v12

    const/4 v9, 0x7

    aput-object v7, v4, v9

    new-array v7, v3, [Ljava/lang/Object;

    const-string v9, "foreach"

    aput-object v9, v7, v5

    const-string v9, "foreach (){\n    \n}"

    aput-object v9, v7, v8

    aput-object v15, v7, v12

    const/16 v9, 0x8

    aput-object v7, v4, v9

    new-array v7, v3, [Ljava/lang/Object;

    aput-object v22, v7, v5

    aput-object v23, v7, v8

    aput-object v15, v7, v12

    const/16 v9, 0x9

    aput-object v7, v4, v9

    new-array v7, v3, [Ljava/lang/Object;

    const-string v9, "case"

    aput-object v9, v7, v5

    const-string v9, "case :"

    aput-object v9, v7, v8

    aput-object v26, v7, v12

    const/16 v9, 0xa

    aput-object v7, v4, v9

    new-array v7, v3, [Ljava/lang/Object;

    const-string v9, "default"

    aput-object v9, v7, v5

    const-string v9, "default:"

    aput-object v9, v7, v8

    aput-object v6, v7, v12

    aput-object v7, v4, v1

    new-array v1, v3, [Ljava/lang/Object;

    const-string v7, "do"

    aput-object v7, v1, v5

    const-string v7, "do{\n    \n}\nwhile ();"

    aput-object v7, v1, v8

    aput-object v11, v1, v12

    const/16 v7, 0xc

    aput-object v1, v4, v7

    new-array v1, v3, [Ljava/lang/Object;

    const-string v7, "break"

    aput-object v7, v1, v5

    const-string v7, "break;"

    aput-object v7, v1, v8

    aput-object v6, v1, v12

    const/16 v7, 0xd

    aput-object v1, v4, v7

    new-array v1, v3, [Ljava/lang/Object;

    const-string v3, "continue"

    aput-object v3, v1, v5

    const-string v3, "continue;"

    aput-object v3, v1, v8

    aput-object v6, v1, v12

    const/16 v3, 0xe

    aput-object v1, v4, v3

    .line 113
    new-instance v1, Landroid/widget/ListView;

    iget-object v3, v0, Ltextwarrior/android/AutoCompletePanel;->_context:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Ltextwarrior/android/AutoCompletePanel;->vLv:Landroid/widget/ListView;

    .line 114
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x1

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    new-instance v1, Landroid/widget/PopupWindow;

    iget-object v3, v0, Ltextwarrior/android/AutoCompletePanel;->vLv:Landroid/widget/ListView;

    invoke-direct {v1, v3}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;)V

    iput-object v1, v0, Ltextwarrior/android/AutoCompletePanel;->_autoCompletePanel:Landroid/widget/PopupWindow;

    .line 116
    invoke-virtual {v1, v8}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 117
    iget-object v1, v0, Ltextwarrior/android/AutoCompletePanel;->_autoCompletePanel:Landroid/widget/PopupWindow;

    sget v3, Lcom/venter/codeeditor/R$style;->AnimBottom:I

    invoke-virtual {v1, v3}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    .line 118
    new-instance v1, Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    iget-object v3, v0, Ltextwarrior/android/AutoCompletePanel;->_context:Landroid/content/Context;

    const v5, 0x1090003

    invoke-direct {v1, v0, v3, v5}, Ltextwarrior/android/AutoCompletePanel$MyAdapter;-><init>(Ltextwarrior/android/AutoCompletePanel;Landroid/content/Context;I)V

    iput-object v1, v0, Ltextwarrior/android/AutoCompletePanel;->_adapter:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    .line 121
    invoke-virtual {v1}, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->getFilter()Landroid/widget/Filter;

    move-result-object v1

    iput-object v1, v0, Ltextwarrior/android/AutoCompletePanel;->_filter:Landroid/widget/Filter;

    .line 123
    iget-object v1, v0, Ltextwarrior/android/AutoCompletePanel;->vLv:Landroid/widget/ListView;

    iget-object v3, v0, Ltextwarrior/android/AutoCompletePanel;->_adapter:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 124
    iget-object v1, v0, Ltextwarrior/android/AutoCompletePanel;->vLv:Landroid/widget/ListView;

    new-instance v3, Ltextwarrior/android/AutoCompletePanel$1;

    invoke-direct {v3, v0, v4, v2}, Ltextwarrior/android/AutoCompletePanel$1;-><init>(Ltextwarrior/android/AutoCompletePanel;[[Ljava/lang/Object;[[Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method private setHeight(I)V
    .registers 3

    .line 256
    iget v0, p0, Ltextwarrior/android/AutoCompletePanel;->_height:I

    if-eq v0, p1, :cond_b

    .line 257
    iput p1, p0, Ltextwarrior/android/AutoCompletePanel;->_height:I

    .line 258
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel;->_autoCompletePanel:Landroid/widget/PopupWindow;

    invoke-virtual {v0, p1}, Landroid/widget/PopupWindow;->setHeight(I)V

    :cond_b
    return-void
.end method

.method private setVerticalOffset(I)V
    .registers 5

    .line 265
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel;->_autoCompletePanel:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->getHeight()I

    move-result v0

    const/4 v1, 0x0

    rsub-int/lit8 v0, v0, 0x0

    if-le p1, v0, :cond_12

    .line 267
    iget-object v2, p0, Ltextwarrior/android/AutoCompletePanel;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    sub-int/2addr p1, v0

    invoke-virtual {v2, v1, p1}, Ltextwarrior/android/FreeScrollingTextField;->scrollBy(II)V

    move p1, v0

    .line 270
    :cond_12
    iget v0, p0, Ltextwarrior/android/AutoCompletePanel;->_verticalOffset:I

    if-eq v0, p1, :cond_1a

    .line 271
    iput p1, p0, Ltextwarrior/android/AutoCompletePanel;->_verticalOffset:I

    .line 272
    iput p1, p0, Ltextwarrior/android/AutoCompletePanel;->y:I

    :cond_1a
    return-void
.end method


# virtual methods
.method public dismiss()V
    .registers 2

    .line 294
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel;->_autoCompletePanel:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 295
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel;->_autoCompletePanel:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_d
    return-void
.end method

.method public declared-synchronized setLanguage(Ltextwarrior/common/Language;)V
    .registers 2

    monitor-enter p0

    .line 299
    :try_start_1
    sput-object p1, Ltextwarrior/android/AutoCompletePanel;->_globalLanguage:Ltextwarrior/common/Language;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    .line 300
    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setWidth(I)V
    .registers 3

    .line 250
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel;->_autoCompletePanel:Landroid/widget/PopupWindow;

    invoke-virtual {v0, p1}, Landroid/widget/PopupWindow;->setWidth(I)V

    return-void
.end method

.method public show()V
    .registers 11

    .line 283
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel;->_autoCompletePanel:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_26

    .line 285
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel;->_autoCompletePanel:Landroid/widget/PopupWindow;

    iget-object v2, p0, Ltextwarrior/android/AutoCompletePanel;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    const/16 v3, 0x30

    invoke-virtual {v0, v2, v3, v1, v1}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 287
    iget-object v4, p0, Ltextwarrior/android/AutoCompletePanel;->_autoCompletePanel:Landroid/widget/PopupWindow;

    iget-object v5, p0, Ltextwarrior/android/AutoCompletePanel;->_textField:Ltextwarrior/android/FreeScrollingTextField;

    const/4 v6, 0x0

    iget v7, p0, Ltextwarrior/android/AutoCompletePanel;->y:I

    invoke-virtual {v4}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v8

    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel;->_autoCompletePanel:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->getHeight()I

    move-result v9

    invoke-virtual/range {v4 .. v9}, Landroid/widget/PopupWindow;->update(Landroid/view/View;IIII)V

    .line 290
    :cond_26
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel;->vLv:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setFadingEdgeLength(I)V

    return-void
.end method

.method public update(Ljava/lang/CharSequence;I)V
    .registers 3

    .line 277
    iput p2, p0, Ltextwarrior/android/AutoCompletePanel;->LjkhIndex:I

    .line 278
    iget-object p2, p0, Ltextwarrior/android/AutoCompletePanel;->_adapter:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    invoke-virtual {p2}, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->restart()V

    .line 279
    iget-object p2, p0, Ltextwarrior/android/AutoCompletePanel;->_filter:Landroid/widget/Filter;

    invoke-virtual {p2, p1}, Landroid/widget/Filter;->filter(Ljava/lang/CharSequence;)V

    return-void
.end method

###### Class textwarrior.android.AutoCompletePanel.AnonymousClass1 (textwarrior.android.AutoCompletePanel$1)
.class Ltextwarrior/android/AutoCompletePanel$1;
.super Ljava/lang/Object;
.source "AutoCompletePanel.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltextwarrior/android/AutoCompletePanel;->initAutoCompletePanel()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field public isReplaced:Z

.field final synthetic this$0:Ltextwarrior/android/AutoCompletePanel;

.field final synthetic val$jsQuickInputArray:[[Ljava/lang/Object;

.field final synthetic val$phpQuickInputArray:[[Ljava/lang/Object;


# direct methods
.method constructor <init>(Ltextwarrior/android/AutoCompletePanel;[[Ljava/lang/Object;[[Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 124
    iput-object p1, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    iput-object p2, p0, Ltextwarrior/android/AutoCompletePanel$1;->val$phpQuickInputArray:[[Ljava/lang/Object;

    iput-object p3, p0, Ltextwarrior/android/AutoCompletePanel$1;->val$jsQuickInputArray:[[Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 126
    iput-boolean p1, p0, Ltextwarrior/android/AutoCompletePanel$1;->isReplaced:Z

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const/4 p1, 0x0

    .line 136
    iput-boolean p1, p0, Ltextwarrior/android/AutoCompletePanel$1;->isReplaced:Z

    .line 137
    check-cast p2, Ltextwarrior/android/AutoCompletePanel$AutoItem;

    iget-object p3, p2, Ltextwarrior/android/AutoCompletePanel$AutoItem;->origin:Ljava/lang/String;

    .line 138
    iget-object p2, p2, Ltextwarrior/android/AutoCompletePanel$AutoItem;->vSType:Ljava/lang/String;

    .line 139
    sget-object p4, Ltextwarrior/android/AutoCompletePanel$2;->$SwitchMap$textwarrior$common$Language$Type:[I

    iget-object p5, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {p5}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object p5

    iget-object p5, p5, Ltextwarrior/android/FreeScrollingTextField;->nowLang:Ltextwarrior/common/Language$Type;

    invoke-virtual {p5}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result p5

    aget p4, p4, p5

    const/4 p5, 0x2

    const/4 v0, 0x1

    if-eq p4, v0, :cond_27

    if-eq p4, p5, :cond_27

    const/4 v1, 0x3

    if-eq p4, v1, :cond_18a

    const/4 p1, 0x4

    if-eq p4, p1, :cond_223

    goto/16 :goto_253

    :cond_27
    const-string p4, "element"

    .line 143
    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_13b

    .line 146
    iget-object p4, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {p4}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fgetoneTags(Ltextwarrior/android/AutoCompletePanel;)Ljava/util/List;

    move-result-object p4

    invoke-interface {p4, p3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p4

    const-string v1, ">"

    const-string v2, "<"

    const-string v3, ""

    const/16 v4, -0x64

    if-eqz p4, :cond_e6

    const-string p4, "br"

    .line 148
    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_6f

    .line 150
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v5}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fgetLjkhIndex(Ltextwarrior/android/AutoCompletePanel;)I

    move-result v5

    if-ne v5, v4, :cond_59

    goto :goto_5a

    :cond_59
    move-object v2, v3

    :goto_5a
    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p4}, Ltextwarrior/android/AutoCompletePanel$1;->replaceText(Ljava/lang/String;)V

    goto/16 :goto_13b

    :cond_6f
    const-string p4, "link"

    .line 154
    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_af

    .line 156
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fgetLjkhIndex(Ltextwarrior/android/AutoCompletePanel;)I

    move-result v1

    if-ne v1, v4, :cond_85

    goto :goto_86

    :cond_85
    move-object v2, v3

    :goto_86
    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v1, " rel=\"stylesheet\" href=\"\">"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p4}, Ltextwarrior/android/AutoCompletePanel$1;->replaceText(Ljava/lang/String;)V

    .line 157
    iget-object p4, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {p4}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object p4

    iget-object v1, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object v1

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    sub-int/2addr v1, p5

    invoke-virtual {p4, v1}, Ltextwarrior/android/FreeScrollingTextField;->moveCaret(I)V

    goto/16 :goto_13b

    .line 161
    :cond_af
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fgetLjkhIndex(Ltextwarrior/android/AutoCompletePanel;)I

    move-result v1

    if-ne v1, v4, :cond_bd

    goto :goto_be

    :cond_bd
    move-object v2, v3

    :goto_be
    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v1, " >"

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p4}, Ltextwarrior/android/AutoCompletePanel$1;->replaceText(Ljava/lang/String;)V

    .line 162
    iget-object p4, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {p4}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object p4

    iget-object v1, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object v1

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    sub-int/2addr v1, v0

    invoke-virtual {p4, v1}, Ltextwarrior/android/FreeScrollingTextField;->moveCaret(I)V

    goto :goto_13b

    .line 169
    :cond_e6
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v5}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fgetLjkhIndex(Ltextwarrior/android/AutoCompletePanel;)I

    move-result v5

    if-ne v5, v4, :cond_f4

    goto :goto_f5

    :cond_f4
    move-object v2, v3

    :goto_f5
    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v2, "></"

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p4}, Ltextwarrior/android/AutoCompletePanel$1;->replaceText(Ljava/lang/String;)V

    .line 170
    iget-object p4, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {p4}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object p4

    iget-object v2, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v2}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object v2

    iget v2, v2, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "</"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v2, v1

    invoke-virtual {p4, v2}, Ltextwarrior/android/FreeScrollingTextField;->moveCaret(I)V

    :cond_13b
    :goto_13b
    const-string p4, "attribute"

    .line 174
    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_18a

    const-string p4, "onclick"

    .line 177
    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_162

    .line 178
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v1, "=\"javascript:\""

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p4}, Ltextwarrior/android/AutoCompletePanel$1;->replaceText(Ljava/lang/String;)V

    goto :goto_178

    .line 180
    :cond_162
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v1, "=\"\""

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, p4}, Ltextwarrior/android/AutoCompletePanel$1;->replaceText(Ljava/lang/String;)V

    .line 181
    :goto_178
    iget-object p4, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {p4}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object p4

    iget-object v1, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object v1

    iget v1, v1, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    sub-int/2addr v1, v0

    invoke-virtual {p4, v1}, Ltextwarrior/android/FreeScrollingTextField;->moveCaret(I)V

    :cond_18a
    const-string p4, "keyword"

    .line 187
    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1db

    .line 191
    iget-object v1, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object v1

    iget-object v1, v1, Ltextwarrior/android/FreeScrollingTextField;->nowLang:Ltextwarrior/common/Language$Type;

    sget-object v2, Ltextwarrior/common/Language$Type;->PHP:Ltextwarrior/common/Language$Type;

    if-ne v1, v2, :cond_1a1

    .line 194
    iget-object v1, p0, Ltextwarrior/android/AutoCompletePanel$1;->val$phpQuickInputArray:[[Ljava/lang/Object;

    goto :goto_1a3

    .line 198
    :cond_1a1
    iget-object v1, p0, Ltextwarrior/android/AutoCompletePanel$1;->val$jsQuickInputArray:[[Ljava/lang/Object;

    :goto_1a3
    move v2, p1

    .line 201
    :goto_1a4
    array-length v3, v1

    if-ge v2, v3, :cond_1db

    .line 203
    aget-object v3, v1, v2

    aget-object v3, v3, p1

    invoke-virtual {p3, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d8

    .line 205
    aget-object p1, v1, v2

    aget-object p1, p1, v0

    check-cast p1, Ljava/lang/String;

    .line 206
    invoke-virtual {p0, p1}, Ltextwarrior/android/AutoCompletePanel$1;->replaceText(Ljava/lang/String;)V

    .line 207
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {p1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object p1

    iget-object v3, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v3}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object v3

    iget v3, v3, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    aget-object v1, v1, v2

    aget-object p5, v1, p5

    check-cast p5, Ljava/lang/Integer;

    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p5

    add-int/2addr v3, p5

    invoke-virtual {p1, v3}, Ltextwarrior/android/FreeScrollingTextField;->moveCaret(I)V

    move p1, v0

    goto :goto_1db

    :cond_1d8
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a4

    :cond_1db
    :goto_1db
    if-nez p1, :cond_216

    .line 217
    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string p4, "function"

    if-nez p1, :cond_1eb

    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1ee

    .line 218
    :cond_1eb
    invoke-virtual {p0, p3}, Ltextwarrior/android/AutoCompletePanel$1;->replaceText(Ljava/lang/String;)V

    .line 219
    :cond_1ee
    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_216

    const-string p1, "()"

    invoke-virtual {p3, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_204

    const-string p1, "[]"

    invoke-virtual {p3, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_216

    .line 221
    :cond_204
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {p1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object p1

    iget-object p4, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {p4}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object p4

    iget p4, p4, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    sub-int/2addr p4, v0

    invoke-virtual {p1, p4}, Ltextwarrior/android/FreeScrollingTextField;->moveCaret(I)V

    .line 225
    :cond_216
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {p1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object p1

    iget-object p1, p1, Ltextwarrior/android/FreeScrollingTextField;->nowLang:Ltextwarrior/common/Language$Type;

    sget-object p4, Ltextwarrior/common/Language$Type;->JS:Ltextwarrior/common/Language$Type;

    if-ne p1, p4, :cond_223

    goto :goto_253

    :cond_223
    const-string p1, "css"

    .line 229
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_253

    .line 232
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ": ;"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ltextwarrior/android/AutoCompletePanel$1;->replaceText(Ljava/lang/String;)V

    .line 233
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {p1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object p1

    iget-object p2, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {p2}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object p2

    iget p2, p2, Ltextwarrior/android/FreeScrollingTextField;->_caretPosition:I

    sub-int/2addr p2, v0

    invoke-virtual {p1, p2}, Ltextwarrior/android/FreeScrollingTextField;->moveCaret(I)V

    .line 237
    :cond_253
    :goto_253
    iget-boolean p1, p0, Ltextwarrior/android/AutoCompletePanel$1;->isReplaced:Z

    if-nez p1, :cond_25a

    .line 239
    invoke-virtual {p0, p3}, Ltextwarrior/android/AutoCompletePanel$1;->replaceText(Ljava/lang/String;)V

    .line 241
    :cond_25a
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {p1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_adapter(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    move-result-object p1

    invoke-virtual {p1}, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->abort()V

    .line 242
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-virtual {p1}, Ltextwarrior/android/AutoCompletePanel;->dismiss()V

    return-void
.end method

.method public replaceText(Ljava/lang/String;)V
    .registers 5

    .line 129
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v0}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object v0

    iget-object v1, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object v1

    invoke-virtual {v1}, Ltextwarrior/android/FreeScrollingTextField;->getCaretPosition()I

    move-result v1

    iget-object v2, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v2}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_constraint(Ltextwarrior/android/AutoCompletePanel;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Ltextwarrior/android/AutoCompletePanel$1;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v2}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_constraint(Ltextwarrior/android/AutoCompletePanel;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2, p1}, Ltextwarrior/android/FreeScrollingTextField;->replaceText(IILjava/lang/String;)V

    const/4 p1, 0x1

    .line 130
    iput-boolean p1, p0, Ltextwarrior/android/AutoCompletePanel$1;->isReplaced:Z

    return-void
.end method

###### Class textwarrior.android.AutoCompletePanel.AnonymousClass2 (textwarrior.android.AutoCompletePanel$2)
.class synthetic Ltextwarrior/android/AutoCompletePanel$2;
.super Ljava/lang/Object;
.source "AutoCompletePanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/android/AutoCompletePanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$textwarrior$common$Language$Type:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 139
    invoke-static {}, Ltextwarrior/common/Language$Type;->values()[Ltextwarrior/common/Language$Type;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Ltextwarrior/android/AutoCompletePanel$2;->$SwitchMap$textwarrior$common$Language$Type:[I

    :try_start_9
    sget-object v1, Ltextwarrior/common/Language$Type;->HTML:Ltextwarrior/common/Language$Type;

    invoke-virtual {v1}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Ltextwarrior/android/AutoCompletePanel$2;->$SwitchMap$textwarrior$common$Language$Type:[I

    sget-object v1, Ltextwarrior/common/Language$Type;->PHP:Ltextwarrior/common/Language$Type;

    invoke-virtual {v1}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Ltextwarrior/android/AutoCompletePanel$2;->$SwitchMap$textwarrior$common$Language$Type:[I

    sget-object v1, Ltextwarrior/common/Language$Type;->JS:Ltextwarrior/common/Language$Type;

    invoke-virtual {v1}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Ltextwarrior/android/AutoCompletePanel$2;->$SwitchMap$textwarrior$common$Language$Type:[I

    sget-object v1, Ltextwarrior/common/Language$Type;->CSS:Ltextwarrior/common/Language$Type;

    invoke-virtual {v1}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    return-void
.end method

###### Class textwarrior.android.AutoCompletePanel.AutoItem (textwarrior.android.AutoCompletePanel$AutoItem)
.class public Ltextwarrior/android/AutoCompletePanel$AutoItem;
.super Landroidx/appcompat/widget/AppCompatTextView;
.source "AutoCompletePanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/android/AutoCompletePanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AutoItem"
.end annotation


# instance fields
.field public origin:Ljava/lang/String;

.field final synthetic this$0:Ltextwarrior/android/AutoCompletePanel;

.field public vSType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ltextwarrior/android/AutoCompletePanel;Landroid/widget/TextView;)V
    .registers 8

    .line 558
    iput-object p1, p0, Ltextwarrior/android/AutoCompletePanel$AutoItem;->this$0:Ltextwarrior/android/AutoCompletePanel;

    .line 559
    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V

    .line 560
    invoke-static {p1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textColor(Ltextwarrior/android/AutoCompletePanel;)I

    move-result p1

    invoke-virtual {p0, p1}, Ltextwarrior/android/AutoCompletePanel$AutoItem;->setTextColor(I)V

    const/high16 p1, 0x41900000    # 18.0f

    .line 561
    invoke-virtual {p0, p1}, Ltextwarrior/android/AutoCompletePanel$AutoItem;->setTextSize(F)V

    .line 562
    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {p1, v0}, Ltextwarrior/android/AutoCompletePanel;->dp2px(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Ltextwarrior/android/AutoCompletePanel;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0}, Ltextwarrior/android/AutoCompletePanel;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v0}, Ltextwarrior/android/AutoCompletePanel;->dp2px(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0, p1, v1, v2, v0}, Ltextwarrior/android/AutoCompletePanel$AutoItem;->setPadding(IIII)V

    .line 563
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "`"

    .line 565
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_59

    .line 567
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ltextwarrior/android/AutoCompletePanel$AutoItem;->origin:Ljava/lang/String;

    .line 568
    invoke-virtual {p0, p2}, Ltextwarrior/android/AutoCompletePanel$AutoItem;->normalMode(Landroid/widget/TextView;)V

    return-void

    .line 571
    :cond_59
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v1, v1, v2

    iput-object v1, p0, Ltextwarrior/android/AutoCompletePanel$AutoItem;->origin:Ljava/lang/String;

    .line 572
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    aget-object p1, p1, v0

    iput-object p1, p0, Ltextwarrior/android/AutoCompletePanel$AutoItem;->vSType:Ljava/lang/String;

    const-string v1, "function"

    .line 574
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/high16 v1, 0x41a00000    # 20.0f

    const/4 v3, 0x0

    if-eqz p1, :cond_9c

    .line 576
    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/venter/codeeditor/R$drawable;->ed_function:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 577
    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ltextwarrior/android/AutoCompletePanel;->dp2px(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, v1}, Ltextwarrior/android/AutoCompletePanel;->dp2px(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p1, v2, v2, v0, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 578
    invoke-virtual {p0, p1, v3, v3, v3}, Ltextwarrior/android/AutoCompletePanel$AutoItem;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_13a

    .line 580
    :cond_9c
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$AutoItem;->vSType:Ljava/lang/String;

    const-string v4, "element"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_cb

    .line 582
    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/venter/codeeditor/R$drawable;->ed_element:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 583
    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ltextwarrior/android/AutoCompletePanel;->dp2px(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, v1}, Ltextwarrior/android/AutoCompletePanel;->dp2px(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p1, v2, v2, v0, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 584
    invoke-virtual {p0, p1, v3, v3, v3}, Ltextwarrior/android/AutoCompletePanel$AutoItem;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_13a

    .line 586
    :cond_cb
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$AutoItem;->vSType:Ljava/lang/String;

    const-string v4, "attribute"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_fa

    .line 588
    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/venter/codeeditor/R$drawable;->ed_attr:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 589
    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ltextwarrior/android/AutoCompletePanel;->dp2px(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, v1}, Ltextwarrior/android/AutoCompletePanel;->dp2px(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p1, v2, v2, v0, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 590
    invoke-virtual {p0, p1, v3, v3, v3}, Ltextwarrior/android/AutoCompletePanel$AutoItem;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_13a

    .line 592
    :cond_fa
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$AutoItem;->vSType:Ljava/lang/String;

    const-string v4, "css"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_129

    .line 594
    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lcom/venter/codeeditor/R$drawable;->ed_css:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 595
    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ltextwarrior/android/AutoCompletePanel;->dp2px(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p2}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, v1}, Ltextwarrior/android/AutoCompletePanel;->dp2px(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p1, v2, v2, v0, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 596
    invoke-virtual {p0, p1, v3, v3, v3}, Ltextwarrior/android/AutoCompletePanel$AutoItem;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_13a

    .line 598
    :cond_129
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$AutoItem;->vSType:Ljava/lang/String;

    const-string v1, "keyword"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_137

    .line 600
    invoke-virtual {p0, v3, v0}, Ltextwarrior/android/AutoCompletePanel$AutoItem;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_13a

    .line 604
    :cond_137
    invoke-virtual {p0, p2}, Ltextwarrior/android/AutoCompletePanel$AutoItem;->normalMode(Landroid/widget/TextView;)V

    .line 606
    :goto_13a
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$AutoItem;->origin:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ltextwarrior/android/AutoCompletePanel$AutoItem;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public normalMode(Landroid/widget/TextView;)V
    .registers 2

    const-string p1, ""

    .line 610
    iput-object p1, p0, Ltextwarrior/android/AutoCompletePanel$AutoItem;->vSType:Ljava/lang/String;

    const/4 p1, 0x0

    .line 611
    invoke-virtual {p0, p1, p1, p1, p1}, Ltextwarrior/android/AutoCompletePanel$AutoItem;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 612
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$AutoItem;->origin:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ltextwarrior/android/AutoCompletePanel$AutoItem;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

###### Class textwarrior.android.AutoCompletePanel.MyAdapter (textwarrior.android.AutoCompletePanel$MyAdapter)
.class Ltextwarrior/android/AutoCompletePanel$MyAdapter;
.super Landroid/widget/ArrayAdapter;
.source "AutoCompletePanel.java"

# interfaces
.implements Landroid/widget/Filterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltextwarrior/android/AutoCompletePanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ljava/lang/String;",
        ">;",
        "Landroid/widget/Filterable;"
    }
.end annotation


# instance fields
.field private _abort:Ltextwarrior/common/Flag;

.field private _h:I

.field private dm:Landroid/util/DisplayMetrics;

.field final synthetic this$0:Ltextwarrior/android/AutoCompletePanel;


# direct methods
.method static bridge synthetic -$$Nest$fget_abort(Ltextwarrior/android/AutoCompletePanel$MyAdapter;)Ltextwarrior/common/Flag;
    .registers 1

    iget-object p0, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->_abort:Ltextwarrior/common/Flag;

    return-object p0
.end method

.method public constructor <init>(Ltextwarrior/android/AutoCompletePanel;Landroid/content/Context;I)V
    .registers 4

    .line 316
    iput-object p1, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    .line 317
    invoke-direct {p0, p2, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 318
    new-instance p1, Ltextwarrior/common/Flag;

    invoke-direct {p1}, Ltextwarrior/common/Flag;-><init>()V

    iput-object p1, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->_abort:Ltextwarrior/common/Flag;

    const/4 p1, 0x0

    .line 319
    invoke-virtual {p0, p1}, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->setNotifyOnChange(Z)V

    .line 320
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iput-object p1, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->dm:Landroid/util/DisplayMetrics;

    return-void
.end method

.method private dp(F)I
    .registers 4

    const/4 v0, 0x1

    .line 331
    iget-object v1, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->dm:Landroid/util/DisplayMetrics;

    invoke-static {v0, p1, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method


# virtual methods
.method public abort()V
    .registers 2

    .line 325
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->_abort:Ltextwarrior/common/Flag;

    invoke-virtual {v0}, Ltextwarrior/common/Flag;->set()V

    return-void
.end method

.method public getFilter()Landroid/widget/Filter;
    .registers 2

    .line 378
    new-instance v0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;

    invoke-direct {v0, p0}, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;-><init>(Ltextwarrior/android/AutoCompletePanel$MyAdapter;)V

    return-object v0
.end method

.method public getItemHeight()I
    .registers 4

    .line 365
    iget v0, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->_h:I

    if-eqz v0, :cond_5

    return v0

    .line 368
    :cond_5
    invoke-virtual {p0}, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    const v1, 0x1090003

    const/4 v2, 0x0

    .line 369
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x0

    .line 370
    invoke-virtual {v0, v1, v1}, Landroid/widget/TextView;->measure(II)V

    .line 371
    invoke-virtual {v0}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v0

    iput v0, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->_h:I

    return v0
.end method

.method public getItemWidth()I
    .registers 3

    .line 361
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v0}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Ltextwarrior/android/FreeScrollingTextField;->measure(II)V

    .line 362
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v0}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object v0

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->getMeasuredWidth()I

    move-result v0

    return v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 5

    .line 337
    invoke-super {p0, p1, p2, p3}, Landroid/widget/ArrayAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 338
    iget-object p2, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {p2}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textColor(Ltextwarrior/android/AutoCompletePanel;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 339
    new-instance p2, Ltextwarrior/android/AutoCompletePanel$AutoItem;

    iget-object p3, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-direct {p2, p3, p1}, Ltextwarrior/android/AutoCompletePanel$AutoItem;-><init>(Ltextwarrior/android/AutoCompletePanel;Landroid/widget/TextView;)V

    .line 340
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 v0, -0x2

    invoke-direct {p1, p3, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1}, Ltextwarrior/android/AutoCompletePanel$AutoItem;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object p2
.end method

.method public restart()V
    .registers 2

    .line 358
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->_abort:Ltextwarrior/common/Flag;

    invoke-virtual {v0}, Ltextwarrior/common/Flag;->clear()V

    return-void
.end method

###### Class textwarrior.android.AutoCompletePanel.MyAdapter.AnonymousClass1 (textwarrior.android.AutoCompletePanel$MyAdapter$1)
.class Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;
.super Landroid/widget/Filter;
.source "AutoCompletePanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltextwarrior/android/AutoCompletePanel$MyAdapter;->getFilter()Landroid/widget/Filter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;


# direct methods
.method constructor <init>(Ltextwarrior/android/AutoCompletePanel$MyAdapter;)V
    .registers 2

    .line 378
    iput-object p1, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    invoke-direct {p0}, Landroid/widget/Filter;-><init>()V

    return-void
.end method


# virtual methods
.method protected performFiltering(Ljava/lang/CharSequence;)Landroid/widget/Filter$FilterResults;
    .registers 18

    .line 397
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 398
    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\."

    .line 399
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 400
    array-length v3, v2

    const-string v4, "`function"

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-le v3, v6, :cond_56

    .line 401
    array-length v1, v2

    add-int/lit8 v1, v1, -0x2

    aget-object v1, v2, v1

    .line 402
    array-length v3, v2

    sub-int/2addr v3, v6

    aget-object v2, v2, v3

    .line 403
    invoke-static {}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$sfget_globalLanguage()Ltextwarrior/common/Language;

    move-result-object v3

    invoke-virtual {v3, v1}, Ltextwarrior/common/Language;->isBasePackage(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_53

    .line 404
    invoke-static {}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$sfget_globalLanguage()Ltextwarrior/common/Language;

    move-result-object v3

    invoke-virtual {v3, v1}, Ltextwarrior/common/Language;->getBasePackage(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 405
    array-length v3, v1

    :goto_32
    if-ge v5, v3, :cond_53

    aget-object v6, v1, v5

    .line 406
    invoke-virtual {v6, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_50

    .line 407
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_50
    add-int/lit8 v5, v5, 0x1

    goto :goto_32

    :cond_53
    move-object v1, v2

    goto/16 :goto_2ab

    .line 411
    :cond_56
    array-length v2, v2

    if-ne v2, v6, :cond_2ab

    .line 412
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v6

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2e

    if-ne v2, v3, :cond_a1

    .line 413
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v6

    invoke-virtual {v1, v5, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 415
    invoke-static {}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$sfget_globalLanguage()Ltextwarrior/common/Language;

    move-result-object v2

    invoke-virtual {v2, v1}, Ltextwarrior/common/Language;->isBasePackage(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9d

    .line 416
    invoke-static {}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$sfget_globalLanguage()Ltextwarrior/common/Language;

    move-result-object v2

    invoke-virtual {v2, v1}, Ltextwarrior/common/Language;->getBasePackage(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 417
    array-length v2, v1

    :goto_82
    if-ge v5, v2, :cond_9d

    aget-object v3, v1, v5

    .line 418
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_82

    :cond_9d
    const-string v1, ""

    goto/16 :goto_2ab

    .line 424
    :cond_a1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 425
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 427
    invoke-static {}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$sfget_globalLanguage()Ltextwarrior/common/Language;

    move-result-object v7

    invoke-virtual {v7}, Ltextwarrior/common/Language;->getKeywords()[Ljava/lang/String;

    move-result-object v7

    .line 428
    array-length v8, v7

    move v9, v5

    :goto_b5
    const-string v10, "`normal"

    if-ge v9, v8, :cond_164

    aget-object v11, v7, v9

    .line 429
    invoke-virtual {v11, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_160

    .line 432
    invoke-static {}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$sfget_globalLanguage()Ltextwarrior/common/Language;

    move-result-object v12

    invoke-virtual {v12, v11}, Ltextwarrior/common/Language;->isHtmlElement(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_fa

    .line 434
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "`element"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_f8

    .line 436
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_f8
    move v12, v5

    goto :goto_fb

    :cond_fa
    move v12, v6

    .line 440
    :goto_fb
    invoke-static {}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$sfget_globalLanguage()Ltextwarrior/common/Language;

    move-result-object v13

    invoke-virtual {v13, v11}, Ltextwarrior/common/Language;->isMyKeyword(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_133

    .line 442
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "`keyword"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_132

    .line 444
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_132
    move v12, v5

    :cond_133
    if-eqz v12, :cond_160

    .line 450
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_160

    .line 451
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_160
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_b5

    .line 456
    :cond_164
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 457
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 459
    invoke-static {}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$sfget_globalLanguage()Ltextwarrior/common/Language;

    move-result-object v9

    invoke-virtual {v9}, Ltextwarrior/common/Language;->getNames()[Ljava/lang/String;

    move-result-object v9

    .line 460
    array-length v11, v9

    move v12, v5

    :goto_178
    if-ge v12, v11, :cond_25b

    aget-object v13, v9, v12

    .line 461
    invoke-virtual {v13, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_257

    .line 464
    invoke-static {}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$sfget_globalLanguage()Ltextwarrior/common/Language;

    move-result-object v14

    invoke-virtual {v14, v13}, Ltextwarrior/common/Language;->isAttr(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_1bb

    .line 466
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "`attribute"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_1b9

    .line 468
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1b9
    move v14, v5

    goto :goto_1bc

    :cond_1bb
    move v14, v6

    .line 472
    :goto_1bc
    invoke-static {}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$sfget_globalLanguage()Ltextwarrior/common/Language;

    move-result-object v15

    invoke-virtual {v15, v13}, Ltextwarrior/common/Language;->isCss(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_1f4

    .line 474
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "`css"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_1f3

    .line 476
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1f3
    move v14, v5

    .line 480
    :cond_1f4
    invoke-static {}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$sfget_globalLanguage()Ltextwarrior/common/Language;

    move-result-object v15

    invoke-virtual {v15, v13}, Ltextwarrior/common/Language;->isMyName(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_22a

    .line 482
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v8, v14}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_229

    .line 484
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v8, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_229
    move v14, v5

    :cond_22a
    if-eqz v14, :cond_257

    .line 490
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_257

    .line 491
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_257
    add-int/lit8 v12, v12, 0x1

    goto/16 :goto_178

    .line 496
    :cond_25b
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_25f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_26f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 497
    check-cast v5, Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_25f

    .line 499
    :cond_26f
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_273
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_283

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 500
    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_273

    .line 502
    :cond_283
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_287
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_297

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 503
    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_287

    .line 505
    :cond_297
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_29b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2ab

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 506
    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_29b

    :cond_2ab
    :goto_2ab
    move-object/from16 v2, p0

    .line 510
    iget-object v3, v2, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    iget-object v3, v3, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v3, v1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fput_constraint(Ltextwarrior/android/AutoCompletePanel;Ljava/lang/CharSequence;)V

    .line 511
    new-instance v1, Landroid/widget/Filter$FilterResults;

    invoke-direct {v1}, Landroid/widget/Filter$FilterResults;-><init>()V

    .line 512
    iput-object v0, v1, Landroid/widget/Filter$FilterResults;->values:Ljava/lang/Object;

    .line 513
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iput v0, v1, Landroid/widget/Filter$FilterResults;->count:I

    return-object v1
.end method

.method protected publishResults(Ljava/lang/CharSequence;Landroid/widget/Filter$FilterResults;)V
    .registers 5

    if-eqz p2, :cond_9e

    .line 521
    iget p1, p2, Landroid/widget/Filter$FilterResults;->count:I

    if-lez p1, :cond_9e

    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    invoke-static {p1}, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->-$$Nest$fget_abort(Ltextwarrior/android/AutoCompletePanel$MyAdapter;)Ltextwarrior/common/Flag;

    move-result-object p1

    invoke-virtual {p1}, Ltextwarrior/common/Flag;->isSet()Z

    move-result p1

    if-nez p1, :cond_9e

    .line 523
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    invoke-virtual {p1}, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->clear()V

    .line 524
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    iget-object v0, p2, Landroid/widget/Filter$FilterResults;->values:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->addAll(Ljava/util/Collection;)V

    .line 526
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    iget-object p1, p1, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {p1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object p1

    invoke-virtual {p1}, Ltextwarrior/android/FreeScrollingTextField;->getCaretY()I

    move-result p1

    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    iget-object v0, v0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v0}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object v0

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->rowHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr p1, v0

    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    iget-object v0, v0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v0}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object v0

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->getScrollY()I

    move-result v0

    sub-int/2addr p1, v0

    .line 528
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    iget-object v0, v0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v0}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object v0

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x3

    iget-object v1, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    invoke-virtual {v1}, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->getItemHeight()I

    move-result v1

    iget p2, p2, Landroid/widget/Filter$FilterResults;->count:I

    mul-int/2addr v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 530
    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    iget-object v0, v0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v0, p2}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$msetHeight(Ltextwarrior/android/AutoCompletePanel;I)V

    .line 531
    iget-object p2, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    iget-object p2, p2, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    iget-object v0, v0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v0}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object v0

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->getWidth()I

    move-result v0

    invoke-virtual {p2, v0}, Ltextwarrior/android/AutoCompletePanel;->setWidth(I)V

    .line 534
    iget-object p2, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    iget-object p2, p2, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    iget-object v0, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    iget-object v0, v0, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-static {v0}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$fget_textField(Ltextwarrior/android/AutoCompletePanel;)Ltextwarrior/android/FreeScrollingTextField;

    move-result-object v0

    invoke-virtual {v0}, Ltextwarrior/android/FreeScrollingTextField;->getHeight()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-static {p2, p1}, Ltextwarrior/android/AutoCompletePanel;->-$$Nest$msetVerticalOffset(Ltextwarrior/android/AutoCompletePanel;I)V

    .line 535
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    invoke-virtual {p1}, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->notifyDataSetChanged()V

    .line 536
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    iget-object p1, p1, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->this$0:Ltextwarrior/android/AutoCompletePanel;

    invoke-virtual {p1}, Ltextwarrior/android/AutoCompletePanel;->show()V

    goto :goto_a3

    .line 540
    :cond_9e
    iget-object p1, p0, Ltextwarrior/android/AutoCompletePanel$MyAdapter$1;->this$1:Ltextwarrior/android/AutoCompletePanel$MyAdapter;

    invoke-virtual {p1}, Ltextwarrior/android/AutoCompletePanel$MyAdapter;->notifyDataSetInvalidated()V

    :goto_a3
    return-void
.end method
