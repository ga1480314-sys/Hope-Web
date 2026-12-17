###### Class com.venter.hopweb.w.base.SelectionLayout (com.venter.hopweb.w.base.SelectionLayout)
.class public final Lcom/venter/hopweb/w/base/SelectionLayout;
.super Landroid/widget/LinearLayout;
.source "SelectionLayout.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;,
        Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSelectionLayout.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SelectionLayout.kt\ncom/venter/hopweb/w/base/SelectionLayout\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 View.kt\nandroidx/core/view/ViewKt\n*L\n1#1,163:1\n13579#2,2:164\n177#3,2:166\n*S KotlinDebug\n*F\n+ 1 SelectionLayout.kt\ncom/venter/hopweb/w/base/SelectionLayout\n*L\n37#1:164,2\n82#1:166,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\u0008\u0007\u0018\u00002\u00020\u0001:\u0002\u001a\u001bB1\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000e\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\n\u00a2\u0006\u0002\u0010\u000bB/\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\r0\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\n\u00a2\u0006\u0002\u0010\u000eB\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u000f\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\u0010J\u0006\u0010\u0015\u001a\u00020\rJ\u0006\u0010\u0016\u001a\u00020\u0017J\u000e\u0010\u0018\u001a\u00020\u00172\u0006\u0010\u0019\u001a\u00020\rR\u0018\u0010\u0004\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u0005X\u0082.\u00a2\u0006\u0004\n\u0002\u0010\u0011R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u0013X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/venter/hopweb/w/base/SelectionLayout;",
        "Landroid/widget/LinearLayout;",
        "context",
        "Landroid/content/Context;",
        "arr",
        "",
        "",
        "onSelectRunnable",
        "Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;",
        "isAutoSplitLines",
        "",
        "(Landroid/content/Context;[Ljava/lang/String;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;Z)V",
        "idArr",
        "",
        "(Landroid/content/Context;[Ljava/lang/Integer;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;Z)V",
        "onSelectedListener",
        "(Landroid/content/Context;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;)V",
        "[Ljava/lang/String;",
        "selectItemList",
        "",
        "Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;",
        "getSelectionIndex",
        "init",
        "",
        "setSelection",
        "wid",
        "OnSelectedListener",
        "SelectItem",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private arr:[Ljava/lang/String;

.field private isAutoSplitLines:Z

.field private final onSelectedListener:Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;

.field private selectItemList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$WOIxuiqX5SApT5XMNDEJnCtROuM(Lcom/venter/hopweb/w/base/SelectionLayout;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/w/base/SelectionLayout;->init$lambda$1(Lcom/venter/hopweb/w/base/SelectionLayout;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onSelectedListener"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/venter/hopweb/w/base/SelectionLayout;->onSelectedListener:Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[Ljava/lang/Integer;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;Z)V
    .registers 9

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "idArr"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onSelectRunnable"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-direct {p0, p1, p3}, Lcom/venter/hopweb/w/base/SelectionLayout;-><init>(Landroid/content/Context;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;)V

    .line 34
    iput-boolean p4, p0, Lcom/venter/hopweb/w/base/SelectionLayout;->isAutoSplitLines:Z

    .line 35
    array-length p3, p2

    new-array p3, p3, [Ljava/lang/String;

    iput-object p3, p0, Lcom/venter/hopweb/w/base/SelectionLayout;->arr:[Ljava/lang/String;

    .line 164
    array-length p3, p2

    const/4 p4, 0x0

    move v0, p4

    :goto_1c
    if-ge p4, p3, :cond_3c

    aget-object v1, p2, p4

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 38
    iget-object v2, p0, Lcom/venter/hopweb/w/base/SelectionLayout;->arr:[Ljava/lang/String;

    if-nez v2, :cond_30

    const-string v2, "arr"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_30
    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v0

    add-int/lit8 p4, p4, 0x1

    move v0, v3

    goto :goto_1c

    .line 40
    :cond_3c
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/SelectionLayout;->init()V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;[Ljava/lang/Integer;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 7

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_5

    const/4 p4, 0x0

    .line 32
    :cond_5
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/venter/hopweb/w/base/SelectionLayout;-><init>(Landroid/content/Context;[Ljava/lang/Integer;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;Z)V
    .registers 6

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "arr"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onSelectRunnable"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    invoke-direct {p0, p1, p3}, Lcom/venter/hopweb/w/base/SelectionLayout;-><init>(Landroid/content/Context;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;)V

    .line 27
    iput-boolean p4, p0, Lcom/venter/hopweb/w/base/SelectionLayout;->isAutoSplitLines:Z

    .line 28
    iput-object p2, p0, Lcom/venter/hopweb/w/base/SelectionLayout;->arr:[Ljava/lang/String;

    .line 29
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/SelectionLayout;->init()V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;[Ljava/lang/String;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 7

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_5

    const/4 p4, 0x0

    .line 25
    :cond_5
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/venter/hopweb/w/base/SelectionLayout;-><init>(Landroid/content/Context;[Ljava/lang/String;Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;Z)V

    return-void
.end method

.method private static final init$lambda$1(Lcom/venter/hopweb/w/base/SelectionLayout;Landroid/view/View;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "null cannot be cast to non-null type com.venter.hopweb.w.base.SelectionLayout.SelectItem"

    .line 87
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;

    invoke-virtual {p1}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->getWid()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/SelectionLayout;->setSelection(I)V

    return-void
.end method


# virtual methods
.method public final getSelectionIndex()I
    .registers 4

    .line 98
    iget-object v0, p0, Lcom/venter/hopweb/w/base/SelectionLayout;->selectItemList:Ljava/util/List;

    if-nez v0, :cond_a

    const-string v0, "selectItemList"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_a
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;

    .line 100
    invoke-virtual {v1}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->getSelectionState()Z

    move-result v2

    if-eqz v2, :cond_e

    .line 101
    invoke-virtual {v1}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->getWid()I

    move-result v0

    return v0

    :cond_25
    const/4 v0, -0x1

    return v0
.end method

.method public final init()V
    .registers 13

    .line 45
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 46
    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/SelectionLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 50
    iget-boolean v1, p0, Lcom/venter/hopweb/w/base/SelectionLayout;->isAutoSplitLines:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_29

    .line 52
    new-instance v1, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/SelectionLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;-><init>(Landroid/content/Context;)V

    check-cast v1, Landroid/view/ViewGroup;

    .line 53
    move-object v3, v1

    check-cast v3, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;

    invoke-virtual {v3, v0}, Lcom/venter/hopweb/w/base/AutoLinefeedLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    move-object v0, v1

    check-cast v0, Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/SelectionLayout;->addView(Landroid/view/View;)V

    goto :goto_71

    .line 58
    :cond_29
    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/SelectionLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 59
    invoke-virtual {v1, v0}, Landroid/widget/HorizontalScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v3, 0x1

    .line 60
    invoke-virtual {v1, v3}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    .line 62
    move-object v3, v1

    check-cast v3, Landroid/view/View;

    invoke-virtual {p0, v3}, Lcom/venter/hopweb/w/base/SelectionLayout;->addView(Landroid/view/View;)V

    .line 64
    new-instance v3, Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/SelectionLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 65
    invoke-virtual {v3, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    move-object v4, v3

    check-cast v4, Landroid/view/View;

    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 68
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/SelectionLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    check-cast v1, Landroid/view/ViewGroup;

    .line 69
    move-object v4, v1

    check-cast v4, Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 70
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 71
    move-object v0, v1

    check-cast v0, Landroid/view/View;

    invoke-virtual {v3, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    const v0, 0x800013

    .line 73
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 77
    :goto_71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lcom/venter/hopweb/w/base/SelectionLayout;->selectItemList:Ljava/util/List;

    .line 79
    iget-object v0, p0, Lcom/venter/hopweb/w/base/SelectionLayout;->arr:[Ljava/lang/String;

    const/4 v3, 0x0

    if-nez v0, :cond_85

    const-string v0, "arr"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_85
    array-length v4, v0

    move v5, v2

    :goto_87
    if-ge v5, v4, :cond_dc

    aget-object v6, v0, v5

    .line 81
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/SelectionLayout;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 82
    move-object v8, v7

    check-cast v8, Landroid/view/View;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/SelectionLayout;->getContext()Landroid/content/Context;

    move-result-object v9

    const/high16 v10, 0x40a00000    # 5.0f

    invoke-static {v9, v10}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v9

    .line 166
    invoke-virtual {v8, v9, v9, v9, v9}, Landroid/view/View;->setPadding(IIII)V

    .line 83
    new-instance v9, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/SelectionLayout;->getContext()Landroid/content/Context;

    move-result-object v10

    const-string v11, "context"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v9, v10, v6}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 84
    invoke-virtual {v9, v5}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setWid(I)V

    .line 85
    invoke-virtual {v9}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->unselect()V

    .line 86
    new-instance v6, Lcom/venter/hopweb/w/base/SelectionLayout$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0}, Lcom/venter/hopweb/w/base/SelectionLayout$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/w/base/SelectionLayout;)V

    invoke-virtual {v9, v6}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 89
    move-object v6, v9

    check-cast v6, Landroid/view/View;

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 90
    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 91
    iget-object v6, p0, Lcom/venter/hopweb/w/base/SelectionLayout;->selectItemList:Ljava/util/List;

    if-nez v6, :cond_d6

    const-string v6, "selectItemList"

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v3

    :cond_d6
    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_87

    .line 94
    :cond_dc
    invoke-virtual {p0, v2}, Lcom/venter/hopweb/w/base/SelectionLayout;->setSelection(I)V

    return-void
.end method

.method public final setSelection(I)V
    .registers 6

    .line 108
    iget-object v0, p0, Lcom/venter/hopweb/w/base/SelectionLayout;->selectItemList:Ljava/util/List;

    const/4 v1, 0x0

    const-string v2, "selectItemList"

    if-nez v0, :cond_b

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_b
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;

    .line 110
    invoke-virtual {v3}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->unselect()V

    goto :goto_f

    .line 112
    :cond_1f
    iget-object v0, p0, Lcom/venter/hopweb/w/base/SelectionLayout;->selectItemList:Ljava/util/List;

    if-nez v0, :cond_27

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_28

    :cond_27
    move-object v1, v0

    :goto_28
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;

    invoke-virtual {v0}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->select()V

    .line 113
    iget-object v0, p0, Lcom/venter/hopweb/w/base/SelectionLayout;->onSelectedListener:Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;

    invoke-interface {v0, p1}, Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;->onSelect(I)V

    return-void
.end method

###### Class com.venter.hopweb.w.base.SelectionLayout.OnSelectedListener (com.venter.hopweb.w.base.SelectionLayout$OnSelectedListener)
.class public interface abstract Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;
.super Ljava/lang/Object;
.source "SelectionLayout.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/w/base/SelectionLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnSelectedListener"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0008f\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&\u00a8\u0006\u0006"
    }
    d2 = {
        "Lcom/venter/hopweb/w/base/SelectionLayout$OnSelectedListener;",
        "",
        "onSelect",
        "",
        "wid",
        "",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# virtual methods
.method public abstract onSelect(I)V
.end method

###### Class com.venter.hopweb.w.base.SelectionLayout.SelectItem (com.venter.hopweb.w.base.SelectionLayout$SelectItem)
.class public final Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;
.super Lcom/google/android/material/card/MaterialCardView;
.source "SelectionLayout.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/w/base/SelectionLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SelectItem"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0006\u0010\u0019\u001a\u00020\u001aJ\u0006\u0010\u001b\u001a\u00020\u001aR\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001a\u0010\u0013\u001a\u00020\u0014X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;",
        "Lcom/google/android/material/card/MaterialCardView;",
        "context",
        "Landroid/content/Context;",
        "text",
        "",
        "(Landroid/content/Context;Ljava/lang/String;)V",
        "selectionState",
        "",
        "getSelectionState",
        "()Z",
        "setSelectionState",
        "(Z)V",
        "textView",
        "Landroid/widget/TextView;",
        "getTextView",
        "()Landroid/widget/TextView;",
        "setTextView",
        "(Landroid/widget/TextView;)V",
        "wid",
        "",
        "getWid",
        "()I",
        "setWid",
        "(I)V",
        "select",
        "",
        "unselect",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private selectionState:Z

.field private textView:Landroid/widget/TextView;

.field private wid:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "text"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 117
    invoke-direct {p0, p1}, Lcom/google/android/material/card/MaterialCardView;-><init>(Landroid/content/Context;)V

    const v0, 0x7f0502e2

    .line 123
    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setStrokeColor(I)V

    const/high16 v1, 0x40000000    # 2.0f

    .line 124
    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setStrokeWidth(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 125
    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setRadius(F)V

    const/4 v1, 0x1

    .line 126
    invoke-virtual {p0, v1}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setClickable(Z)V

    .line 127
    invoke-virtual {p0, v1}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setFocusable(Z)V

    const/4 v1, 0x0

    .line 128
    invoke-virtual {p0, v1}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setCardElevation(F)V

    const v1, 0x7f05001b

    .line 129
    invoke-static {p1, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setCardBackgroundColor(I)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 130
    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v3

    .line 131
    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p1, v1}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v1

    .line 130
    invoke-virtual {p0, v2, v3, v4, v1}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setContentPadding(IIII)V

    .line 133
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->textView:Landroid/widget/TextView;

    const/high16 v2, 0x41500000    # 13.0f

    .line 134
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 135
    iget-object v1, p0, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->textView:Landroid/widget/TextView;

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 136
    iget-object p1, p0, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->textView:Landroid/widget/TextView;

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    iget-object p1, p0, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->textView:Landroid/widget/TextView;

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final getSelectionState()Z
    .registers 2

    .line 120
    iget-boolean v0, p0, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->selectionState:Z

    return v0
.end method

.method public final getTextView()Landroid/widget/TextView;
    .registers 2

    .line 119
    iget-object v0, p0, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->textView:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getWid()I
    .registers 2

    .line 121
    iget v0, p0, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->wid:I

    return v0
.end method

.method public final select()V
    .registers 3

    const/4 v0, 0x0

    .line 142
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setClickable(Z)V

    .line 143
    iget-object v0, p0, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->textView:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 144
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f050032

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setCardBackgroundColor(I)V

    .line 145
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setStrokeColor(I)V

    const/4 v0, 0x1

    .line 146
    iput-boolean v0, p0, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->selectionState:Z

    return-void
.end method

.method public final setSelectionState(Z)V
    .registers 2

    .line 120
    iput-boolean p1, p0, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->selectionState:Z

    return-void
.end method

.method public final setTextView(Landroid/widget/TextView;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 119
    iput-object p1, p0, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->textView:Landroid/widget/TextView;

    return-void
.end method

.method public final setWid(I)V
    .registers 2

    .line 121
    iput p1, p0, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->wid:I

    return-void
.end method

.method public final unselect()V
    .registers 4

    const/4 v0, 0x1

    .line 151
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setClickable(Z)V

    .line 152
    iget-object v0, p0, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->textView:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0502e2

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 153
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f05001b

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setCardBackgroundColor(I)V

    .line 154
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->setStrokeColor(I)V

    const/4 v0, 0x0

    .line 155
    iput-boolean v0, p0, Lcom/venter/hopweb/w/base/SelectionLayout$SelectItem;->selectionState:Z

    return-void
.end method

###### Class com.venter.hopweb.w.base.SelectionLayout$$ExternalSyntheticLambda0 (com.venter.hopweb.w.base.SelectionLayout$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/w/base/SelectionLayout$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/w/base/SelectionLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/w/base/SelectionLayout;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/w/base/SelectionLayout$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/w/base/SelectionLayout;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/w/base/SelectionLayout$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/w/base/SelectionLayout;

    invoke-static {v0, p1}, Lcom/venter/hopweb/w/base/SelectionLayout;->$r8$lambda$WOIxuiqX5SApT5XMNDEJnCtROuM(Lcom/venter/hopweb/w/base/SelectionLayout;Landroid/view/View;)V

    return-void
.end method
