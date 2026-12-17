###### Class com.venter.hopweb.u.add.AddClass (com.venter.hopweb.u.add.AddClass)
.class public Lcom/venter/hopweb/u/add/AddClass;
.super Ljava/lang/Object;
.source "AddClass.java"


# instance fields
.field private final ADD_TYPE_CHOICE:I

.field private final ADD_TYPE_CHOICE_WITHOUT_DEFAULT:I

.field private final ADD_TYPE_NUM:I

.field private final ADD_TYPE_STYLE:I

.field private final ADD_TYPE_TEXT:I

.field private Eo:Lcom/venter/hopweb/w/Editor;

.field Ly:Landroid/widget/LinearLayout;

.field SaAllAdd:[[Ljava/lang/Object;

.field private SaEmsName:[Ljava/lang/String;

.field private ctx:Landroid/content/Context;


# direct methods
.method static bridge synthetic -$$Nest$fgetEo(Lcom/venter/hopweb/u/add/AddClass;)Lcom/venter/hopweb/w/Editor;
    .registers 1

    iget-object p0, p0, Lcom/venter/hopweb/u/add/AddClass;->Eo:Lcom/venter/hopweb/w/Editor;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/venter/hopweb/w/Editor;)V
    .registers 7

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lcom/venter/hopweb/u/add/AddClass;->ADD_TYPE_TEXT:I

    const/4 v1, 0x2

    .line 23
    iput v1, p0, Lcom/venter/hopweb/u/add/AddClass;->ADD_TYPE_NUM:I

    const/4 v1, 0x3

    .line 25
    iput v1, p0, Lcom/venter/hopweb/u/add/AddClass;->ADD_TYPE_STYLE:I

    const/4 v1, 0x4

    .line 27
    iput v1, p0, Lcom/venter/hopweb/u/add/AddClass;->ADD_TYPE_CHOICE:I

    const/4 v1, 0x5

    .line 29
    iput v1, p0, Lcom/venter/hopweb/u/add/AddClass;->ADD_TYPE_CHOICE_WITHOUT_DEFAULT:I

    .line 36
    iput-object p1, p0, Lcom/venter/hopweb/u/add/AddClass;->ctx:Landroid/content/Context;

    .line 37
    iput-object p2, p0, Lcom/venter/hopweb/u/add/AddClass;->Eo:Lcom/venter/hopweb/w/Editor;

    .line 39
    sget-object p1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p1, p1, Lcom/venter/hopweb/u/Vers;->OaAdd:[[Ljava/lang/Object;

    array-length p1, p1

    new-array p1, p1, [Ljava/lang/String;

    iput-object p1, p0, Lcom/venter/hopweb/u/add/AddClass;->SaEmsName:[Ljava/lang/String;

    move p1, v0

    .line 40
    :goto_20
    sget-object p2, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p2, p2, Lcom/venter/hopweb/u/Vers;->OaAdd:[[Ljava/lang/Object;

    array-length p2, p2

    if-ge p1, p2, :cond_6a

    .line 42
    iget-object p2, p0, Lcom/venter/hopweb/u/add/AddClass;->SaEmsName:[Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/venter/hopweb/u/add/AddClass;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v3, v3, Lcom/venter/hopweb/u/Vers;->OaAdd:[[Ljava/lang/Object;

    aget-object v3, v3, p1

    aget-object v3, v3, v0

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v2, v2, Lcom/venter/hopweb/u/Vers;->OaAdd:[[Ljava/lang/Object;

    aget-object v2, v2, p1

    const/4 v3, 0x1

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_20

    :cond_6a
    return-void
.end method


# virtual methods
.method public AddEms(I)V
    .registers 19

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 74
    new-instance v2, Landroid/widget/ScrollView;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/u/add/AddClass;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 75
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 76
    new-instance v4, Landroid/widget/RelativeLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/u/add/AddClass;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 77
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/u/add/AddClass;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v5, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/venter/hopweb/u/add/AddClass;->Ly:Landroid/widget/LinearLayout;

    .line 79
    new-instance v8, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v8, v6, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    iget-object v5, v0, Lcom/venter/hopweb/u/add/AddClass;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 81
    iget-object v5, v0, Lcom/venter/hopweb/u/add/AddClass;->Ly:Landroid/widget/LinearLayout;

    const/16 v6, 0x1e

    invoke-virtual {v5, v6, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 82
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 83
    iget-object v5, v0, Lcom/venter/hopweb/u/add/AddClass;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    .line 85
    new-instance v4, Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/u/add/AddClass;->getContext()Landroid/content/Context;

    move-result-object v6

    const v7, 0x7f100158

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/u/add/AddClass;->getContext()Landroid/content/Context;

    move-result-object v6

    sget-object v8, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v8, v8, Lcom/venter/hopweb/u/Vers;->OaAdd:[[Ljava/lang/Object;

    aget-object v8, v8, v1

    const/4 v9, 0x0

    aget-object v8, v8, v9

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    .line 87
    sget-object v5, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v5, v5, Lcom/venter/hopweb/u/Vers;->OaAdd:[[Ljava/lang/Object;

    aget-object v5, v5, v1

    const/4 v6, 0x2

    aget-object v5, v5, v6

    const/4 v8, 0x3

    if-eqz v5, :cond_e7

    .line 89
    sget-object v5, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v5, v5, Lcom/venter/hopweb/u/Vers;->OaAdd:[[Ljava/lang/Object;

    aget-object v5, v5, v1

    aget-object v5, v5, v6

    check-cast v5, [[Ljava/lang/Object;

    array-length v5, v5

    sget-object v10, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v10, v10, Lcom/venter/hopweb/u/Vers;->OaAddPub:[[Ljava/lang/Object;

    array-length v10, v10

    add-int/2addr v5, v10

    new-array v10, v6, [I

    aput v8, v10, v3

    aput v5, v10, v9

    const-class v5, Ljava/lang/Object;

    invoke-static {v5, v10}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[Ljava/lang/Object;

    iput-object v5, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    move v5, v9

    .line 91
    :goto_b1
    sget-object v10, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v10, v10, Lcom/venter/hopweb/u/Vers;->OaAdd:[[Ljava/lang/Object;

    aget-object v10, v10, v1

    aget-object v10, v10, v6

    check-cast v10, [[Ljava/lang/Object;

    array-length v10, v10

    if-ge v5, v10, :cond_d1

    .line 93
    iget-object v10, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    sget-object v11, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v11, v11, Lcom/venter/hopweb/u/Vers;->OaAdd:[[Ljava/lang/Object;

    aget-object v11, v11, v1

    aget-object v11, v11, v6

    check-cast v11, [[Ljava/lang/Object;

    aget-object v11, v11, v5

    aput-object v11, v10, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_b1

    :cond_d1
    move v10, v9

    .line 95
    :goto_d2
    sget-object v11, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v11, v11, Lcom/venter/hopweb/u/Vers;->OaAddPub:[[Ljava/lang/Object;

    array-length v11, v11

    if-ge v10, v11, :cond_ed

    .line 97
    iget-object v11, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    sget-object v12, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v12, v12, Lcom/venter/hopweb/u/Vers;->OaAddPub:[[Ljava/lang/Object;

    aget-object v12, v12, v10

    aput-object v12, v11, v5

    add-int/lit8 v10, v10, 0x1

    add-int/2addr v5, v3

    goto :goto_d2

    .line 102
    :cond_e7
    sget-object v5, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v5, v5, Lcom/venter/hopweb/u/Vers;->OaAddPub:[[Ljava/lang/Object;

    iput-object v5, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    :cond_ed
    move v5, v9

    .line 105
    :goto_ee
    iget-object v10, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    array-length v11, v10

    if-ge v5, v11, :cond_1e8

    .line 108
    aget-object v10, v10, v5

    aget-object v10, v10, v6

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-eqz v10, :cond_1bc

    if-eq v10, v6, :cond_190

    if-eq v10, v8, :cond_168

    const/4 v11, 0x4

    if-eq v10, v11, :cond_13b

    const/4 v11, 0x5

    if-eq v10, v11, :cond_10b

    goto/16 :goto_1e3

    .line 131
    :cond_10b
    new-instance v15, Lcom/venter/hopweb/w/base/ChoiceLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/u/add/AddClass;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v15, v10}, Lcom/venter/hopweb/w/base/ChoiceLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x0

    .line 132
    iget-object v10, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v10, v10, v5

    aget-object v12, v10, v3

    move-object v13, v12

    check-cast v13, Ljava/lang/String;

    aget-object v10, v10, v9

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v14

    iget-object v10, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v10, v10, v5

    aget-object v16, v10, v8

    move-object v10, v15

    move v12, v5

    move-object v6, v15

    move-object/from16 v15, v16

    invoke-virtual/range {v10 .. v15}, Lcom/venter/hopweb/w/base/ChoiceLayout;->build(ZILjava/lang/String;ILjava/lang/Object;)V

    .line 133
    iget-object v10, v0, Lcom/venter/hopweb/u/add/AddClass;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_1e3

    .line 126
    :cond_13b
    new-instance v6, Lcom/venter/hopweb/w/base/ChoiceLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/u/add/AddClass;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v6, v10}, Lcom/venter/hopweb/w/base/ChoiceLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x1

    .line 127
    iget-object v10, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v10, v10, v5

    aget-object v12, v10, v3

    move-object v13, v12

    check-cast v13, Ljava/lang/String;

    aget-object v10, v10, v9

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v14

    iget-object v10, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v10, v10, v5

    aget-object v15, v10, v8

    move-object v10, v6

    move v12, v5

    invoke-virtual/range {v10 .. v15}, Lcom/venter/hopweb/w/base/ChoiceLayout;->build(ZILjava/lang/String;ILjava/lang/Object;)V

    .line 128
    iget-object v10, v0, Lcom/venter/hopweb/u/add/AddClass;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_1e3

    .line 116
    :cond_168
    new-instance v6, Lcom/venter/hopweb/w/base/StyleLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/u/add/AddClass;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v6, v10}, Lcom/venter/hopweb/w/base/StyleLayout;-><init>(Landroid/content/Context;)V

    .line 117
    iget-object v10, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v10, v10, v5

    aget-object v11, v10, v3

    check-cast v11, Ljava/lang/String;

    aget-object v10, v10, v9

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    iget-object v12, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v12, v12, v5

    aget-object v12, v12, v8

    invoke-virtual {v6, v5, v11, v10, v12}, Lcom/venter/hopweb/w/base/StyleLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 118
    iget-object v10, v0, Lcom/venter/hopweb/u/add/AddClass;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1e3

    .line 121
    :cond_190
    new-instance v6, Lcom/venter/hopweb/w/base/NumLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/u/add/AddClass;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v6, v10}, Lcom/venter/hopweb/w/base/NumLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x1

    .line 122
    iget-object v10, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v10, v10, v5

    aget-object v12, v10, v3

    move-object v13, v12

    check-cast v13, Ljava/lang/String;

    aget-object v10, v10, v9

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v14

    iget-object v10, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v10, v10, v5

    aget-object v15, v10, v8

    move-object v10, v6

    move v12, v5

    invoke-virtual/range {v10 .. v15}, Lcom/venter/hopweb/w/base/NumLayout;->build(ZILjava/lang/String;ILjava/lang/Object;)V

    .line 123
    iget-object v10, v0, Lcom/venter/hopweb/u/add/AddClass;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1e3

    .line 111
    :cond_1bc
    new-instance v6, Lcom/venter/hopweb/w/base/TextLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/u/add/AddClass;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v6, v10}, Lcom/venter/hopweb/w/base/TextLayout;-><init>(Landroid/content/Context;)V

    .line 112
    iget-object v10, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v10, v10, v5

    aget-object v11, v10, v3

    check-cast v11, Ljava/lang/String;

    aget-object v10, v10, v9

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    iget-object v12, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v12, v12, v5

    aget-object v12, v12, v8

    invoke-virtual {v6, v5, v11, v10, v12}, Lcom/venter/hopweb/w/base/TextLayout;->build(ILjava/lang/String;ILjava/lang/Object;)V

    .line 113
    iget-object v10, v0, Lcom/venter/hopweb/u/add/AddClass;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_1e3
    add-int/lit8 v5, v5, 0x1

    const/4 v6, 0x2

    goto/16 :goto_ee

    .line 142
    :cond_1e8
    new-instance v3, Lcom/venter/hopweb/w/Dl;

    invoke-virtual/range {p0 .. p0}, Lcom/venter/hopweb/u/add/AddClass;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v3, v5}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 143
    iget-object v5, v3, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {v5, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 144
    iget-object v4, v3, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {v4, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 145
    iget-object v2, v3, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    new-instance v4, Lcom/venter/hopweb/u/add/AddClass$2;

    invoke-direct {v4, v0, v1}, Lcom/venter/hopweb/u/add/AddClass$2;-><init>(Lcom/venter/hopweb/u/add/AddClass;I)V

    invoke-virtual {v2, v7, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 208
    invoke-virtual {v3}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method public builder()V
    .registers 5

    .line 48
    new-instance v0, Lcom/venter/hopweb/w/Dl;

    invoke-virtual {p0}, Lcom/venter/hopweb/u/add/AddClass;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 49
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f100158

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 50
    iget-object v1, v0, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/venter/hopweb/u/add/AddClass;->SaEmsName:[Ljava/lang/String;

    new-instance v3, Lcom/venter/hopweb/u/add/AddClass$1;

    invoke-direct {v3, p0}, Lcom/venter/hopweb/u/add/AddClass$1;-><init>(Lcom/venter/hopweb/u/add/AddClass;)V

    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 68
    invoke-virtual {v0}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method public getContext()Landroid/content/Context;
    .registers 2

    .line 212
    iget-object v0, p0, Lcom/venter/hopweb/u/add/AddClass;->ctx:Landroid/content/Context;

    return-object v0
.end method

###### Class com.venter.hopweb.u.add.AddClass.AnonymousClass1 (com.venter.hopweb.u.add.AddClass$1)
.class Lcom/venter/hopweb/u/add/AddClass$1;
.super Ljava/lang/Object;
.source "AddClass.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/u/add/AddClass;->builder()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/u/add/AddClass;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/u/add/AddClass;)V
    .registers 2

    .line 50
    iput-object p1, p0, Lcom/venter/hopweb/u/add/AddClass$1;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const/4 p1, 0x6

    if-eq p2, p1, :cond_1f

    const/16 p1, 0xa

    if-eq p2, p1, :cond_d

    .line 63
    iget-object p1, p0, Lcom/venter/hopweb/u/add/AddClass$1;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    invoke-virtual {p1, p2}, Lcom/venter/hopweb/u/add/AddClass;->AddEms(I)V

    goto :goto_30

    .line 60
    :cond_d
    new-instance p1, Lcom/venter/hopweb/u/add/AddCSS;

    iget-object p2, p0, Lcom/venter/hopweb/u/add/AddClass$1;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    invoke-virtual {p2}, Lcom/venter/hopweb/u/add/AddClass;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object v0, p0, Lcom/venter/hopweb/u/add/AddClass$1;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    invoke-static {v0}, Lcom/venter/hopweb/u/add/AddClass;->-$$Nest$fgetEo(Lcom/venter/hopweb/u/add/AddClass;)Lcom/venter/hopweb/w/Editor;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Lcom/venter/hopweb/u/add/AddCSS;-><init>(Landroid/content/Context;Lcom/venter/hopweb/w/Editor;)V

    goto :goto_30

    .line 57
    :cond_1f
    new-instance p1, Lcom/venter/hopweb/u/add/AddTable;

    iget-object p2, p0, Lcom/venter/hopweb/u/add/AddClass$1;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    invoke-virtual {p2}, Lcom/venter/hopweb/u/add/AddClass;->getContext()Landroid/content/Context;

    move-result-object p2

    iget-object v0, p0, Lcom/venter/hopweb/u/add/AddClass$1;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    invoke-static {v0}, Lcom/venter/hopweb/u/add/AddClass;->-$$Nest$fgetEo(Lcom/venter/hopweb/u/add/AddClass;)Lcom/venter/hopweb/w/Editor;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Lcom/venter/hopweb/u/add/AddTable;-><init>(Landroid/content/Context;Lcom/venter/hopweb/w/Editor;)V

    :goto_30
    return-void
.end method

###### Class com.venter.hopweb.u.add.AddClass.AnonymousClass2 (com.venter.hopweb.u.add.AddClass$2)
.class Lcom/venter/hopweb/u/add/AddClass$2;
.super Ljava/lang/Object;
.source "AddClass.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/u/add/AddClass;->AddEms(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/venter/hopweb/u/add/AddClass;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lcom/venter/hopweb/u/add/AddClass;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 145
    iput-object p1, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    iput p2, p0, Lcom/venter/hopweb/u/add/AddClass$2;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 8

    .line 149
    new-instance p1, Ljava/lang/String;

    const-string p2, ""

    invoke-direct {p1, p2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 150
    :goto_8
    iget-object v0, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    iget-object v0, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    array-length v0, v0

    const/4 v1, 0x3

    if-ge p2, v0, :cond_12c

    .line 155
    :try_start_10
    iget-object v0, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    iget-object v0, v0, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v0, v0, p2

    const/4 v2, 0x2

    aget-object v0, v0, v2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_1f} :catch_128

    const-string v3, " "

    const/4 v4, 0x4

    if-eqz v0, :cond_eb

    if-eq v0, v2, :cond_ad

    if-eq v0, v1, :cond_6e

    if-eq v0, v4, :cond_2f

    const/4 v1, 0x5

    if-eq v0, v1, :cond_2f

    goto/16 :goto_128

    .line 187
    :cond_2f
    :try_start_2f
    iget-object v0, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    iget-object v0, v0, Lcom/venter/hopweb/u/add/AddClass;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/venter/hopweb/w/base/ChoiceLayout;

    .line 188
    iget-object v1, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    iget-object v1, v1, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v1, v1, p2

    aget-object v1, v1, v4

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/w/base/ChoiceLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 189
    iget-object v2, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    iget-object v2, v2, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v2, v2, p2

    aget-object v2, v2, v4

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/venter/hopweb/w/base/ChoiceLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_128

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_128

    .line 167
    :cond_6e
    iget-object v0, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    iget-object v0, v0, Lcom/venter/hopweb/u/add/AddClass;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/venter/hopweb/w/base/StyleLayout;

    .line 168
    iget-object v1, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    iget-object v1, v1, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v1, v1, p2

    aget-object v1, v1, v4

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/w/base/StyleLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 169
    iget-object v2, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    iget-object v2, v2, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v2, v2, p2

    aget-object v2, v2, v4

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/venter/hopweb/w/base/StyleLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_128

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_128

    .line 176
    :cond_ad
    iget-object v0, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    iget-object v0, v0, Lcom/venter/hopweb/u/add/AddClass;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/venter/hopweb/w/base/NumLayout;

    .line 177
    iget-object v1, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    iget-object v1, v1, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v1, v1, p2

    aget-object v1, v1, v4

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/w/base/NumLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 178
    iget-object v2, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    iget-object v2, v2, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v2, v2, p2

    aget-object v2, v2, v4

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/venter/hopweb/w/base/NumLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_128

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_128

    .line 158
    :cond_eb
    iget-object v0, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    iget-object v0, v0, Lcom/venter/hopweb/u/add/AddClass;->Ly:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/venter/hopweb/w/base/TextLayout;

    .line 159
    iget-object v1, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    iget-object v1, v1, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v1, v1, p2

    aget-object v1, v1, v4

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 160
    iget-object v2, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    iget-object v2, v2, Lcom/venter/hopweb/u/add/AddClass;->SaAllAdd:[[Ljava/lang/Object;

    aget-object v2, v2, p2

    aget-object v2, v2, v4

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/venter/hopweb/w/base/TextLayout;->getText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_128

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_128
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_128} :catch_128

    :catch_128
    :cond_128
    :goto_128
    add-int/lit8 p2, p2, 0x1

    goto/16 :goto_8

    .line 203
    :cond_12c
    sget-object p2, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object p2, p2, Lcom/venter/hopweb/u/Vers;->OaAdd:[[Ljava/lang/Object;

    iget v0, p0, Lcom/venter/hopweb/u/add/AddClass$2;->val$index:I

    aget-object p2, p2, v0

    aget-object p2, p2, v1

    check-cast p2, Ljava/lang/String;

    const-string v0, "$"

    .line 204
    invoke-virtual {p2, v0, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 205
    iget-object p2, p0, Lcom/venter/hopweb/u/add/AddClass$2;->this$0:Lcom/venter/hopweb/u/add/AddClass;

    invoke-static {p2}, Lcom/venter/hopweb/u/add/AddClass;->-$$Nest$fgetEo(Lcom/venter/hopweb/u/add/AddClass;)Lcom/venter/hopweb/w/Editor;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/venter/hopweb/w/Editor;->insert(Ljava/lang/String;)V

    return-void
.end method
