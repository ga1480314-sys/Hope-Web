###### Class com.venter.filepicker.FilePicker (com.venter.filepicker.FilePicker)
.class public final Lcom/venter/filepicker/FilePicker;
.super Ljava/lang/Object;
.source "FilePicker.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/filepicker/FilePicker$BookmarkManager;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFilePicker.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FilePicker.kt\ncom/venter/filepicker/FilePicker\n+ 2 View.kt\nandroidx/core/view/ViewKt\n+ 3 TextView.kt\nandroidx/core/widget/TextViewKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 5 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n+ 6 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,460:1\n177#2,2:461\n177#2,2:482\n177#2,2:484\n177#2,2:486\n177#2,2:488\n65#3,16:463\n93#3,3:479\n6143#4,2:490\n37#5,2:492\n1#6:494\n*S KotlinDebug\n*F\n+ 1 FilePicker.kt\ncom/venter/filepicker/FilePicker\n*L\n75#1:461,2\n94#1:482,2\n130#1:484,2\n143#1:486,2\n158#1:488,2\n84#1:463,16\n84#1:479,3\n289#1:490,2\n313#1:492,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000p\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\n\u0018\u00002\u00020\u0001:\u0001CB\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0010\u00105\u001a\u0002062\u0006\u00107\u001a\u000208H\u0002J\u001e\u00109\u001a\u00020:2\u0008\u0008\u0002\u0010;\u001a\u00020\u000c2\n\u0008\u0002\u0010<\u001a\u0004\u0018\u00010\u0014H\u0002J!\u0010=\u001a\u00020:2\u0008\u0010>\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010?\u001a\u00020\u0005H\u0002\u00a2\u0006\u0002\u0010@J\u0006\u0010A\u001a\u00020:J\u0008\u0010B\u001a\u00020:H\u0002R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001c\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018R$\u0010\u001a\u001a\u00020\u00052\u0006\u0010\u0019\u001a\u00020\u0005@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001b\u0010\u001c\"\u0004\u0008\u001d\u0010\u001eR\u001a\u0010\u001f\u001a\u00020\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008 \u0010!\"\u0004\u0008\"\u0010#R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\u001cR\u000e\u0010$\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010%\u001a\u0004\u0018\u00010&X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\'\u0010(\"\u0004\u0008)\u0010*R\u000e\u0010+\u001a\u00020,X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020.X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u000200X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u00101\u001a\u000202X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u00103\u001a\u000204X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006D"
    }
    d2 = {
        "Lcom/venter/filepicker/FilePicker;",
        "",
        "context",
        "Landroid/content/Context;",
        "isNightTheme",
        "",
        "(Landroid/content/Context;Z)V",
        "bookmarkManager",
        "Lcom/venter/filepicker/FilePicker$BookmarkManager;",
        "getContext",
        "()Landroid/content/Context;",
        "currectFolder",
        "Ljava/io/File;",
        "dialog",
        "Landroidx/appcompat/app/AlertDialog;",
        "getDialog",
        "()Landroidx/appcompat/app/AlertDialog;",
        "setDialog",
        "(Landroidx/appcompat/app/AlertDialog;)V",
        "dialogTitle",
        "",
        "getDialogTitle",
        "()Ljava/lang/String;",
        "setDialogTitle",
        "(Ljava/lang/String;)V",
        "value",
        "forPickingFolder",
        "getForPickingFolder",
        "()Z",
        "setForPickingFolder",
        "(Z)V",
        "homeFolder",
        "getHomeFolder",
        "()Ljava/io/File;",
        "setHomeFolder",
        "(Ljava/io/File;)V",
        "isViewModeList",
        "onSelectedListener",
        "Lcom/venter/filepicker/OnSelectedListener;",
        "getOnSelectedListener",
        "()Lcom/venter/filepicker/OnSelectedListener;",
        "setOnSelectedListener",
        "(Lcom/venter/filepicker/OnSelectedListener;)V",
        "pathScrollView",
        "Landroid/widget/HorizontalScrollView;",
        "pathTextView",
        "Landroid/widget/TextView;",
        "recycleView",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "searchButton",
        "Landroid/widget/ImageButton;",
        "searchEditText",
        "Landroid/widget/EditText;",
        "dp2px",
        "",
        "dpValue",
        "",
        "goto",
        "",
        "targetFolder",
        "nameFilter",
        "searchMode",
        "openSearch",
        "isChangePath",
        "(Ljava/lang/Boolean;Z)V",
        "show",
        "showBookmarks",
        "BookmarkManager",
        "VenterFilePicker_release"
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
.field private final bookmarkManager:Lcom/venter/filepicker/FilePicker$BookmarkManager;

.field private final context:Landroid/content/Context;

.field private currectFolder:Ljava/io/File;

.field private dialog:Landroidx/appcompat/app/AlertDialog;

.field private dialogTitle:Ljava/lang/String;

.field private forPickingFolder:Z

.field private homeFolder:Ljava/io/File;

.field private final isNightTheme:Z

.field private isViewModeList:Z

.field private onSelectedListener:Lcom/venter/filepicker/OnSelectedListener;

.field private pathScrollView:Landroid/widget/HorizontalScrollView;

.field private pathTextView:Landroid/widget/TextView;

.field private recycleView:Landroidx/recyclerview/widget/RecyclerView;

.field private searchButton:Landroid/widget/ImageButton;

.field private searchEditText:Landroid/widget/EditText;


# direct methods
.method public static synthetic $r8$lambda$0equ_d7LoSDYtN942QINX5-1wQk(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/filepicker/FilePicker;->showBookmarks$lambda$12(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$1O-Js47ldpcsV2LD2DhoHxeHafs(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/filepicker/FilePicker;->show$lambda$8(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7P5kZvggVTSmCi7fyzvmN91o4fE(Landroid/widget/ImageButton;Lcom/venter/filepicker/FilePicker;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/view/View;)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/venter/filepicker/FilePicker;->show$lambda$5(Landroid/widget/ImageButton;Lcom/venter/filepicker/FilePicker;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RZ8d2SRDk9ypRWfNm7EUNmDySvc(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/filepicker/FilePicker;->show$lambda$6(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cm8b8V-TNnycG8gMl1nmRVSl7CM(Lcom/venter/filepicker/FilePicker;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/filepicker/FilePicker;->goto$lambda$10(Lcom/venter/filepicker/FilePicker;)V

    return-void
.end method

.method public static synthetic $r8$lambda$e8c5nR8Rd8defeNRRaK_6j0OBkc(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/filepicker/FilePicker;->show$lambda$4(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fafqut6cU2fM8Q6pYSS_VuzmwWw(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/filepicker/FilePicker;->show$lambda$2(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$lJ1IYaawmeqGy-GJdN5jw-W05SU(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/filepicker/FilePicker;->show$lambda$3(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rBX2zE3I6q_995fstKIS8X5DeJI(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/filepicker/FilePicker;->show$lambda$9(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uvIgRlIwOqOtTg0vJni00zSZ33E(Lcom/venter/filepicker/FilePicker;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/venter/filepicker/FilePicker;->show$lambda$2$lambda$1(Lcom/venter/filepicker/FilePicker;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    .line 27
    iput-boolean p2, p0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    .line 28
    sget p2, Lcom/venter/filepicker/R$string;->pick_file:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/venter/filepicker/FilePicker;->dialogTitle:Ljava/lang/String;

    .line 36
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p2

    const-string v0, "getExternalStorageDirectory()"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/venter/filepicker/FilePicker;->homeFolder:Ljava/io/File;

    .line 42
    iput-object p2, p0, Lcom/venter/filepicker/FilePicker;->currectFolder:Ljava/io/File;

    const/4 p2, 0x1

    .line 43
    iput-boolean p2, p0, Lcom/venter/filepicker/FilePicker;->isViewModeList:Z

    .line 51
    new-instance p2, Lcom/venter/filepicker/FilePicker$BookmarkManager;

    invoke-direct {p2, p1}, Lcom/venter/filepicker/FilePicker$BookmarkManager;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/venter/filepicker/FilePicker;->bookmarkManager:Lcom/venter/filepicker/FilePicker$BookmarkManager;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 5

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x0

    .line 26
    :cond_5
    invoke-direct {p0, p1, p2}, Lcom/venter/filepicker/FilePicker;-><init>(Landroid/content/Context;Z)V

    return-void
.end method

.method public static final synthetic access$getBookmarkManager$p(Lcom/venter/filepicker/FilePicker;)Lcom/venter/filepicker/FilePicker$BookmarkManager;
    .registers 1

    .line 26
    iget-object p0, p0, Lcom/venter/filepicker/FilePicker;->bookmarkManager:Lcom/venter/filepicker/FilePicker$BookmarkManager;

    return-object p0
.end method

.method public static final synthetic access$getCurrectFolder$p(Lcom/venter/filepicker/FilePicker;)Ljava/io/File;
    .registers 1

    .line 26
    iget-object p0, p0, Lcom/venter/filepicker/FilePicker;->currectFolder:Ljava/io/File;

    return-object p0
.end method

.method public static final synthetic access$getSearchEditText$p(Lcom/venter/filepicker/FilePicker;)Landroid/widget/EditText;
    .registers 1

    .line 26
    iget-object p0, p0, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    return-object p0
.end method

.method public static final synthetic access$goto(Lcom/venter/filepicker/FilePicker;Ljava/io/File;Ljava/lang/String;)V
    .registers 3

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/venter/filepicker/FilePicker;->goto(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method private final dp2px(F)I
    .registers 3

    .line 54
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private final goto(Ljava/io/File;Ljava/lang/String;)V
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 271
    iput-object v1, v0, Lcom/venter/filepicker/FilePicker;->currectFolder:Ljava/io/File;

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-nez v2, :cond_25

    .line 273
    iget-object v6, v0, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    if-nez v6, :cond_17

    const-string v6, "searchEditText"

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v5

    :cond_17
    invoke-virtual {v6}, Landroid/widget/EditText;->getVisibility()I

    move-result v6

    if-nez v6, :cond_25

    .line 275
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1, v4, v3, v5}, Lcom/venter/filepicker/FilePicker;->searchMode$default(Lcom/venter/filepicker/FilePicker;Ljava/lang/Boolean;ZILjava/lang/Object;)V

    return-void

    .line 279
    :cond_25
    iget-object v6, v0, Lcom/venter/filepicker/FilePicker;->pathTextView:Landroid/widget/TextView;

    if-nez v6, :cond_2f

    const-string v6, "pathTextView"

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v5

    :cond_2f
    iget-object v7, v0, Lcom/venter/filepicker/FilePicker;->currectFolder:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 280
    iget-object v6, v0, Lcom/venter/filepicker/FilePicker;->pathScrollView:Landroid/widget/HorizontalScrollView;

    if-nez v6, :cond_44

    const-string v6, "pathScrollView"

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v5

    :cond_44
    new-instance v7, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda2;

    invoke-direct {v7, v0}, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda2;-><init>(Lcom/venter/filepicker/FilePicker;)V

    invoke-virtual {v6, v7}, Landroid/widget/HorizontalScrollView;->post(Ljava/lang/Runnable;)Z

    .line 284
    iget-object v6, v0, Lcom/venter/filepicker/FilePicker;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    const-string v7, "recycleView"

    if-nez v6, :cond_56

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v5

    .line 285
    :cond_56
    iget-boolean v8, v0, Lcom/venter/filepicker/FilePicker;->isViewModeList:Z

    const/4 v9, 0x1

    if-eqz v8, :cond_65

    new-instance v3, Landroidx/recyclerview/widget/LinearLayoutManager;

    iget-object v8, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v3, v8}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    goto :goto_6d

    .line 286
    :cond_65
    new-instance v8, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;

    invoke-direct {v8, v3, v9}, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;-><init>(II)V

    move-object v3, v8

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    .line 284
    :goto_6d
    invoke-virtual {v6, v3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 288
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_83

    .line 490
    array-length v3, v1

    if-le v3, v9, :cond_83

    new-instance v3, Lcom/venter/filepicker/FilePicker$goto$$inlined$sortBy$1;

    invoke-direct {v3}, Lcom/venter/filepicker/FilePicker$goto$$inlined$sortBy$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v1, v3}, Lkotlin/collections/ArraysKt;->sortWith([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 293
    :cond_83
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 294
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/List;

    if-eqz v1, :cond_105

    .line 298
    array-length v8, v1

    move v10, v4

    :goto_95
    if-ge v10, v8, :cond_105

    aget-object v11, v1, v10

    .line 300
    iget-boolean v12, v0, Lcom/venter/filepicker/FilePicker;->forPickingFolder:Z

    if-eqz v12, :cond_a3

    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v12

    if-nez v12, :cond_102

    :cond_a3
    if-eqz v2, :cond_e8

    .line 301
    move-object v12, v2

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, ""

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_e8

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    const-string v13, "file.name"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    const-string/jumbo v13, "this as java.lang.String).toLowerCase(Locale.ROOT)"

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v14, v12

    check-cast v14, Ljava/lang/CharSequence;

    .line 302
    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x6

    const/16 v19, 0x0

    invoke-static/range {v14 .. v19}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v12

    const/4 v13, -0x1

    if-eq v12, v13, :cond_102

    .line 304
    :cond_e8
    sget-object v12, Lcom/venter/filepicker/FileModel;->Companion:Lcom/venter/filepicker/FileModel$Companion;

    const-string v13, "file"

    invoke-static {v11, v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Lcom/venter/filepicker/FileModel$Companion;->getFileModel(Ljava/io/File;)Lcom/venter/filepicker/FileModel;

    move-result-object v11

    .line 306
    invoke-virtual {v11}, Lcom/venter/filepicker/FileModel;->getType()Lcom/venter/filepicker/FileType;

    move-result-object v12

    sget-object v13, Lcom/venter/filepicker/FileType;->FOLDER:Lcom/venter/filepicker/FileType;

    if-ne v12, v13, :cond_ff

    .line 307
    invoke-interface {v3, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_102

    .line 309
    :cond_ff
    invoke-interface {v6, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_102
    :goto_102
    add-int/lit8 v10, v10, 0x1

    goto :goto_95

    .line 313
    :cond_105
    new-instance v1, Lcom/venter/filepicker/FileAdapter;

    iget-boolean v2, v0, Lcom/venter/filepicker/FilePicker;->isViewModeList:Z

    xor-int/lit8 v12, v2, 0x1

    check-cast v3, Ljava/util/Collection;

    check-cast v6, Ljava/lang/Iterable;

    invoke-static {v3, v6}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    new-array v3, v4, [Lcom/venter/filepicker/FileModel;

    .line 493
    invoke-interface {v2, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, [Lcom/venter/filepicker/FileModel;

    .line 314
    iget-boolean v14, v0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    new-instance v2, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$1;

    invoke-direct {v2, v0}, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$1;-><init>(Lcom/venter/filepicker/FilePicker;)V

    move-object v15, v2

    check-cast v15, Lcom/venter/filepicker/OnItemClickListener;

    .line 327
    new-instance v2, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2;

    invoke-direct {v2, v0}, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$2;-><init>(Lcom/venter/filepicker/FilePicker;)V

    move-object/from16 v16, v2

    check-cast v16, Lcom/venter/filepicker/OnItemLongClickListener;

    move-object v11, v1

    .line 313
    invoke-direct/range {v11 .. v16}, Lcom/venter/filepicker/FileAdapter;-><init>(Z[Lcom/venter/filepicker/FileModel;ZLcom/venter/filepicker/OnItemClickListener;Lcom/venter/filepicker/OnItemLongClickListener;)V

    .line 345
    iget-object v2, v0, Lcom/venter/filepicker/FilePicker;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v2, :cond_13d

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_13e

    :cond_13d
    move-object v5, v2

    :goto_13e
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v5, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method static synthetic goto$default(Lcom/venter/filepicker/FilePicker;Ljava/io/File;Ljava/lang/String;ILjava/lang/Object;)V
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    .line 269
    iget-object p1, p0, Lcom/venter/filepicker/FilePicker;->homeFolder:Ljava/io/File;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_b

    const/4 p2, 0x0

    :cond_b
    invoke-direct {p0, p1, p2}, Lcom/venter/filepicker/FilePicker;->goto(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method private static final goto$lambda$10(Lcom/venter/filepicker/FilePicker;)V
    .registers 2

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 281
    iget-object p0, p0, Lcom/venter/filepicker/FilePicker;->pathScrollView:Landroid/widget/HorizontalScrollView;

    if-nez p0, :cond_10

    const-string p0, "pathScrollView"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_10
    const/16 v0, 0x42

    invoke-virtual {p0, v0}, Landroid/widget/HorizontalScrollView;->fullScroll(I)Z

    return-void
.end method

.method private final searchMode(Ljava/lang/Boolean;Z)V
    .registers 9

    const/4 v0, 0x0

    const/16 v1, 0x8

    const-string v2, "searchEditText"

    const/4 v3, 0x0

    if-nez p1, :cond_1d

    .line 239
    iget-object p1, p0, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    if-nez p1, :cond_10

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v3

    :cond_10
    invoke-virtual {p1}, Landroid/widget/EditText;->getVisibility()I

    move-result p1

    if-ne p1, v1, :cond_18

    const/4 p1, 0x1

    goto :goto_19

    :cond_18
    move p1, v0

    :goto_19
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 242
    :cond_1d
    iget-object v4, p0, Lcom/venter/filepicker/FilePicker;->pathScrollView:Landroid/widget/HorizontalScrollView;

    if-nez v4, :cond_27

    const-string v4, "pathScrollView"

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v3

    :cond_27
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_2f

    move v5, v1

    goto :goto_30

    :cond_2f
    move v5, v0

    :goto_30
    invoke-virtual {v4, v5}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 243
    iget-object v4, p0, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    if-nez v4, :cond_3b

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v3

    :cond_3b
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_42

    goto :goto_43

    :cond_42
    move v0, v1

    :goto_43
    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setVisibility(I)V

    .line 245
    iget-boolean v0, p0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    if-eqz v0, :cond_4c

    const/4 v0, -0x1

    goto :goto_4e

    :cond_4c
    const/high16 v0, -0x1000000

    .line 247
    :goto_4e
    iget-object v1, p0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    sget v4, Lcom/venter/filepicker/R$drawable;->search:I

    invoke-static {v1, v4}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 248
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 250
    iget-object v4, p0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    sget v5, Lcom/venter/filepicker/R$drawable;->close:I

    invoke-static {v4, v5}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 251
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4, v0}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 253
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker;->searchButton:Landroid/widget/ImageButton;

    if-nez v0, :cond_74

    const-string v0, "searchButton"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_74
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_7b

    move-object v1, v4

    :cond_7b
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 255
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const-string v0, ""

    if-eqz p1, :cond_c7

    .line 257
    iget-object p1, p0, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    if-nez p1, :cond_8e

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v3

    :cond_8e
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_ef

    .line 259
    iget-object p1, p0, Lcom/venter/filepicker/FilePicker;->currectFolder:Ljava/io/File;

    iget-object p2, p0, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    if-nez p2, :cond_b0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_b1

    :cond_b0
    move-object v3, p2

    :goto_b1
    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/venter/filepicker/FilePicker;->goto(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_ef

    .line 264
    :cond_c7
    iget-object p1, p0, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    if-nez p1, :cond_cf

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_d0

    :cond_cf
    move-object v3, p1

    :goto_d0
    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ea

    if-eqz p2, :cond_ef

    .line 265
    :cond_ea
    iget-object p1, p0, Lcom/venter/filepicker/FilePicker;->currectFolder:Ljava/io/File;

    invoke-direct {p0, p1, v0}, Lcom/venter/filepicker/FilePicker;->goto(Ljava/io/File;Ljava/lang/String;)V

    :cond_ef
    :goto_ef
    return-void
.end method

.method static synthetic searchMode$default(Lcom/venter/filepicker/FilePicker;Ljava/lang/Boolean;ZILjava/lang/Object;)V
    .registers 5

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x1

    .line 234
    :cond_5
    invoke-direct {p0, p1, p2}, Lcom/venter/filepicker/FilePicker;->searchMode(Ljava/lang/Boolean;Z)V

    return-void
.end method

.method private static final show$lambda$2(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V
    .registers 5

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 104
    sget v0, Lcom/venter/filepicker/R$string;->skip_path:I

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 105
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 106
    new-instance v1, Landroid/text/Editable$Factory;

    invoke-direct {v1}, Landroid/text/Editable$Factory;-><init>()V

    iget-object v2, p0, Lcom/venter/filepicker/FilePicker;->currectFolder:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/text/Editable$Factory;->newEditable(Ljava/lang/CharSequence;)Landroid/text/Editable;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 107
    move-object v1, v0

    check-cast v1, Landroid/view/View;

    invoke-virtual {p1, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 108
    new-instance v1, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda0;-><init>(Lcom/venter/filepicker/FilePicker;Landroid/widget/EditText;)V

    const v0, 0x104000a

    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 115
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 116
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 117
    iget-boolean p0, p0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    if-eqz p0, :cond_52

    sget p0, Lcom/venter/filepicker/R$drawable;->dialog_night:I

    goto :goto_54

    :cond_52
    sget p0, Lcom/venter/filepicker/R$drawable;->dialog:I

    .line 116
    :goto_54
    invoke-virtual {p1, p0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    return-void
.end method

.method private static final show$lambda$2$lambda$1(Lcom/venter/filepicker/FilePicker;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .registers 4

    const-string/jumbo p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "$pathEditText"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    :try_start_b
    new-instance p2, Ljava/io/File;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x2

    const/4 p3, 0x0

    invoke-static {p0, p2, p3, p1, p3}, Lcom/venter/filepicker/FilePicker;->goto$default(Lcom/venter/filepicker/FilePicker;Ljava/io/File;Ljava/lang/String;ILjava/lang/Object;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_1d} :catch_1d

    :catch_1d
    return-void
.end method

.method private static final show$lambda$3(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V
    .registers 2

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    invoke-direct {p0}, Lcom/venter/filepicker/FilePicker;->showBookmarks()V

    return-void
.end method

.method private static final show$lambda$4(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V
    .registers 3

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 145
    invoke-direct {p0, p1, v0}, Lcom/venter/filepicker/FilePicker;->searchMode(Ljava/lang/Boolean;Z)V

    return-void
.end method

.method private static final show$lambda$5(Landroid/widget/ImageButton;Lcom/venter/filepicker/FilePicker;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/view/View;)V
    .registers 5

    const-string p4, "$viewModeButton"

    invoke-static {p0, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo p4, "this$0"

    invoke-static {p1, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 161
    iget-boolean p4, p1, Lcom/venter/filepicker/FilePicker;->isViewModeList:Z

    if-eqz p4, :cond_10

    goto :goto_11

    :cond_10
    move-object p2, p3

    .line 160
    :goto_11
    invoke-virtual {p0, p2}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 162
    iget-boolean p0, p1, Lcom/venter/filepicker/FilePicker;->isViewModeList:Z

    xor-int/lit8 p0, p0, 0x1

    iput-boolean p0, p1, Lcom/venter/filepicker/FilePicker;->isViewModeList:Z

    .line 163
    iget-object p0, p1, Lcom/venter/filepicker/FilePicker;->currectFolder:Ljava/io/File;

    .line 164
    iget-object p2, p1, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    const-string p3, "searchEditText"

    const/4 p4, 0x0

    if-nez p2, :cond_27

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p2, p4

    :cond_27
    invoke-virtual {p2}, Landroid/widget/EditText;->getVisibility()I

    move-result p2

    if-nez p2, :cond_48

    iget-object p2, p1, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    if-nez p2, :cond_35

    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_36

    :cond_35
    move-object p4, p2

    :goto_36
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    .line 163
    :cond_48
    invoke-direct {p1, p0, p4}, Lcom/venter/filepicker/FilePicker;->goto(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method private static final show$lambda$6(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V
    .registers 3

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 218
    iget-object p1, p0, Lcom/venter/filepicker/FilePicker;->onSelectedListener:Lcom/venter/filepicker/OnSelectedListener;

    if-eqz p1, :cond_14

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker;->dialog:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object p0, p0, Lcom/venter/filepicker/FilePicker;->currectFolder:Ljava/io/File;

    invoke-interface {p1, v0, p0}, Lcom/venter/filepicker/OnSelectedListener;->run(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    :cond_14
    return-void
.end method

.method private static final show$lambda$8(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V
    .registers 4

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 223
    iget-object p1, p0, Lcom/venter/filepicker/FilePicker;->currectFolder:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_13

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p0, p1, v1, v0, v1}, Lcom/venter/filepicker/FilePicker;->goto$default(Lcom/venter/filepicker/FilePicker;Ljava/io/File;Ljava/lang/String;ILjava/lang/Object;)V

    :cond_13
    return-void
.end method

.method private static final show$lambda$9(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V
    .registers 3

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    const/4 v0, 0x3

    .line 227
    invoke-static {p0, p1, p1, v0, p1}, Lcom/venter/filepicker/FilePicker;->goto$default(Lcom/venter/filepicker/FilePicker;Ljava/io/File;Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method private final showBookmarks()V
    .registers 8

    .line 350
    new-instance v0, Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    .line 351
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    iget-object v2, p0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 353
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 354
    sget v2, Lcom/venter/filepicker/R$string;->bookmark:I

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 355
    move-object v2, v0

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 356
    sget v2, Lcom/venter/filepicker/R$string;->help:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 358
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    .line 359
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 360
    iget-boolean v3, p0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    if-eqz v3, :cond_3d

    sget v3, Lcom/venter/filepicker/R$drawable;->dialog_night:I

    goto :goto_3f

    :cond_3d
    sget v3, Lcom/venter/filepicker/R$drawable;->dialog:I

    .line 359
    :goto_3f
    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    const/4 v2, -0x1

    .line 362
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda1;-><init>(Lcom/venter/filepicker/FilePicker;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 375
    new-instance v2, Lcom/venter/filepicker/BookmarksAdapter;

    iget-object v3, p0, Lcom/venter/filepicker/FilePicker;->bookmarkManager:Lcom/venter/filepicker/FilePicker$BookmarkManager;

    invoke-virtual {v3}, Lcom/venter/filepicker/FilePicker$BookmarkManager;->readBookmarksAsFileModelArray()[Lcom/venter/filepicker/FileModel;

    move-result-object v3

    .line 376
    iget-boolean v4, p0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    .line 377
    new-instance v5, Lcom/venter/filepicker/FilePicker$showBookmarks$2;

    invoke-direct {v5, v1, p0}, Lcom/venter/filepicker/FilePicker$showBookmarks$2;-><init>(Landroidx/appcompat/app/AlertDialog;Lcom/venter/filepicker/FilePicker;)V

    check-cast v5, Lcom/venter/filepicker/OnItemClickListener;

    .line 383
    new-instance v6, Lcom/venter/filepicker/FilePicker$showBookmarks$3;

    invoke-direct {v6, p0, v1}, Lcom/venter/filepicker/FilePicker$showBookmarks$3;-><init>(Lcom/venter/filepicker/FilePicker;Landroidx/appcompat/app/AlertDialog;)V

    check-cast v6, Lcom/venter/filepicker/OnItemLongClickListener;

    .line 375
    invoke-direct {v2, v3, v4, v5, v6}, Lcom/venter/filepicker/BookmarksAdapter;-><init>([Lcom/venter/filepicker/FileModel;ZLcom/venter/filepicker/OnItemClickListener;Lcom/venter/filepicker/OnItemLongClickListener;)V

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method private static final showBookmarks$lambda$12(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V
    .registers 4

    const-string/jumbo p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 363
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 364
    sget v0, Lcom/venter/filepicker/R$string;->help:I

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 365
    sget v0, Lcom/venter/filepicker/R$string;->bookmark_help:I

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    const v0, 0x104000a

    const/4 v1, 0x0

    .line 366
    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 368
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 369
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 370
    iget-boolean p0, p0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    if-eqz p0, :cond_30

    sget p0, Lcom/venter/filepicker/R$drawable;->dialog_night:I

    goto :goto_32

    :cond_30
    sget p0, Lcom/venter/filepicker/R$drawable;->dialog:I

    .line 369
    :goto_32
    invoke-virtual {v0, p0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 372
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .registers 2

    .line 26
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    return-object v0
.end method

.method public final getDialog()Landroidx/appcompat/app/AlertDialog;
    .registers 2

    .line 40
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker;->dialog:Landroidx/appcompat/app/AlertDialog;

    return-object v0
.end method

.method public final getDialogTitle()Ljava/lang/String;
    .registers 2

    .line 28
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker;->dialogTitle:Ljava/lang/String;

    return-object v0
.end method

.method public final getForPickingFolder()Z
    .registers 2

    .line 30
    iget-boolean v0, p0, Lcom/venter/filepicker/FilePicker;->forPickingFolder:Z

    return v0
.end method

.method public final getHomeFolder()Ljava/io/File;
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker;->homeFolder:Ljava/io/File;

    return-object v0
.end method

.method public final getOnSelectedListener()Lcom/venter/filepicker/OnSelectedListener;
    .registers 2

    .line 38
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker;->onSelectedListener:Lcom/venter/filepicker/OnSelectedListener;

    return-object v0
.end method

.method public final isNightTheme()Z
    .registers 2

    .line 27
    iget-boolean v0, p0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    return v0
.end method

.method public final setDialog(Landroidx/appcompat/app/AlertDialog;)V
    .registers 2

    .line 40
    iput-object p1, p0, Lcom/venter/filepicker/FilePicker;->dialog:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method public final setDialogTitle(Ljava/lang/String;)V
    .registers 2

    .line 28
    iput-object p1, p0, Lcom/venter/filepicker/FilePicker;->dialogTitle:Ljava/lang/String;

    return-void
.end method

.method public final setForPickingFolder(Z)V
    .registers 3

    .line 32
    iput-boolean p1, p0, Lcom/venter/filepicker/FilePicker;->forPickingFolder:Z

    .line 33
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    if-eqz p1, :cond_9

    sget p1, Lcom/venter/filepicker/R$string;->pick_folder:I

    goto :goto_b

    :cond_9
    sget p1, Lcom/venter/filepicker/R$string;->pick_file:I

    :goto_b
    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker;->dialogTitle:Ljava/lang/String;

    return-void
.end method

.method public final setHomeFolder(Ljava/io/File;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    iput-object p1, p0, Lcom/venter/filepicker/FilePicker;->homeFolder:Ljava/io/File;

    return-void
.end method

.method public final setOnSelectedListener(Lcom/venter/filepicker/OnSelectedListener;)V
    .registers 2

    .line 38
    iput-object p1, p0, Lcom/venter/filepicker/FilePicker;->onSelectedListener:Lcom/venter/filepicker/OnSelectedListener;

    return-void
.end method

.method public final show()V
    .registers 19

    move-object/from16 v0, p0

    .line 60
    iget-boolean v1, v0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "OKK"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    iget-boolean v1, v0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    const/4 v3, -0x1

    if-eqz v1, :cond_14

    move v1, v3

    goto :goto_16

    :cond_14
    const/high16 v1, -0x1000000

    .line 64
    :goto_16
    new-instance v4, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v5, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 65
    iget-object v5, v0, Lcom/venter/filepicker/FilePicker;->dialogTitle:Ljava/lang/String;

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 67
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    .line 68
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x11

    .line 69
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 71
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    .line 72
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 73
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v10, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v10, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    move-object v10, v8

    check-cast v10, Landroid/view/View;

    const/high16 v12, 0x41200000    # 10.0f

    invoke-direct {v0, v12}, Lcom/venter/filepicker/FilePicker;->dp2px(F)I

    move-result v13

    .line 461
    invoke-virtual {v10, v13, v13, v13, v13}, Landroid/view/View;->setPadding(IIII)V

    .line 76
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 78
    new-instance v7, Landroid/widget/EditText;

    iget-object v13, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v7, v13}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    .line 79
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v13, v11, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v13, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v7, v13}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    iget-object v7, v0, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    const-string v13, "searchEditText"

    const/4 v15, 0x0

    if-nez v7, :cond_79

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v15

    :cond_79
    invoke-virtual {v7, v6}, Landroid/widget/EditText;->setInputType(I)V

    .line 82
    iget-object v7, v0, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    if-nez v7, :cond_84

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v15

    :cond_84
    invoke-virtual {v7, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 83
    iget-object v7, v0, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    if-nez v7, :cond_8f

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v15

    :cond_8f
    const/4 v2, 0x3

    invoke-virtual {v7, v2}, Landroid/widget/EditText;->setGravity(I)V

    .line 84
    iget-object v7, v0, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    if-nez v7, :cond_9b

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v15

    :cond_9b
    check-cast v7, Landroid/widget/TextView;

    .line 478
    new-instance v9, Lcom/venter/filepicker/FilePicker$show$$inlined$addTextChangedListener$default$1;

    invoke-direct {v9, v0}, Lcom/venter/filepicker/FilePicker$show$$inlined$addTextChangedListener$default$1;-><init>(Lcom/venter/filepicker/FilePicker;)V

    .line 479
    check-cast v9, Landroid/text/TextWatcher;

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 88
    iget-object v7, v0, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    if-nez v7, :cond_af

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v15

    :cond_af
    const/16 v9, 0x8

    invoke-virtual {v7, v9}, Landroid/widget/EditText;->setVisibility(I)V

    .line 90
    new-instance v7, Landroid/widget/HorizontalScrollView;

    iget-object v9, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v7, v9}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lcom/venter/filepicker/FilePicker;->pathScrollView:Landroid/widget/HorizontalScrollView;

    .line 91
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v11, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v9, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v7, v9}, Landroid/widget/HorizontalScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    iget-object v7, v0, Lcom/venter/filepicker/FilePicker;->pathScrollView:Landroid/widget/HorizontalScrollView;

    const-string v9, "pathScrollView"

    if-nez v7, :cond_d1

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v15

    :cond_d1
    invoke-virtual {v7, v6}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    .line 94
    iget-object v6, v0, Lcom/venter/filepicker/FilePicker;->pathScrollView:Landroid/widget/HorizontalScrollView;

    if-nez v6, :cond_dc

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v15

    :cond_dc
    check-cast v6, Landroid/view/View;

    invoke-direct {v0, v12}, Lcom/venter/filepicker/FilePicker;->dp2px(F)I

    move-result v7

    .line 482
    invoke-virtual {v6, v7, v7, v7, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 96
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/venter/filepicker/FilePicker;->pathTextView:Landroid/widget/TextView;

    .line 97
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v7, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    iget-object v6, v0, Lcom/venter/filepicker/FilePicker;->pathTextView:Landroid/widget/TextView;

    const-string v7, "pathTextView"

    if-nez v6, :cond_102

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v15

    :cond_102
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 100
    iget-object v6, v0, Lcom/venter/filepicker/FilePicker;->pathTextView:Landroid/widget/TextView;

    if-nez v6, :cond_10d

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v15

    :cond_10d
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 102
    iget-object v6, v0, Lcom/venter/filepicker/FilePicker;->pathTextView:Landroid/widget/TextView;

    if-nez v6, :cond_118

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v15

    :cond_118
    new-instance v2, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0}, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda3;-><init>(Lcom/venter/filepicker/FilePicker;)V

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    iget-object v2, v0, Lcom/venter/filepicker/FilePicker;->pathScrollView:Landroid/widget/HorizontalScrollView;

    if-nez v2, :cond_128

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v15

    :cond_128
    iget-object v6, v0, Lcom/venter/filepicker/FilePicker;->pathTextView:Landroid/widget/TextView;

    if-nez v6, :cond_130

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v15

    :cond_130
    check-cast v6, Landroid/view/View;

    invoke-virtual {v2, v6}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 122
    new-instance v2, Landroid/widget/ImageButton;

    iget-object v6, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v2, v6}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 123
    iget-object v6, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    sget v7, Lcom/venter/filepicker/R$drawable;->bookmarks:I

    invoke-static {v6, v7}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    .line 124
    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v6, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 125
    invoke-virtual {v2, v6}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 126
    new-instance v6, Landroid/graphics/drawable/RippleDrawable;

    .line 127
    iget-boolean v7, v0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    if-eqz v7, :cond_155

    move v7, v3

    goto :goto_157

    :cond_155
    const/high16 v7, -0x1000000

    :goto_157
    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    .line 126
    invoke-direct {v6, v7, v15, v15}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    check-cast v6, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v6}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 129
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x41f00000    # 30.0f

    invoke-direct {v0, v7}, Lcom/venter/filepicker/FilePicker;->dp2px(F)I

    move-result v12

    invoke-direct {v0, v7}, Lcom/venter/filepicker/FilePicker;->dp2px(F)I

    move-result v11

    invoke-direct {v6, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v6}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    move-object v6, v2

    check-cast v6, Landroid/view/View;

    const/high16 v11, 0x40a00000    # 5.0f

    invoke-direct {v0, v11}, Lcom/venter/filepicker/FilePicker;->dp2px(F)I

    move-result v12

    .line 484
    invoke-virtual {v6, v12, v12, v12, v12}, Landroid/view/View;->setPadding(IIII)V

    .line 131
    new-instance v12, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda4;

    invoke-direct {v12, v0}, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda4;-><init>(Lcom/venter/filepicker/FilePicker;)V

    invoke-virtual {v2, v12}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 135
    new-instance v2, Landroid/widget/ImageButton;

    iget-object v12, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v2, v12}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/venter/filepicker/FilePicker;->searchButton:Landroid/widget/ImageButton;

    .line 136
    iget-object v2, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    sget v12, Lcom/venter/filepicker/R$drawable;->search:I

    invoke-static {v2, v12}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 137
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 138
    iget-object v12, v0, Lcom/venter/filepicker/FilePicker;->searchButton:Landroid/widget/ImageButton;

    const-string v17, "searchButton"

    if-nez v12, :cond_1ac

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v12, v15

    :cond_1ac
    invoke-virtual {v12, v2}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 139
    iget-object v2, v0, Lcom/venter/filepicker/FilePicker;->searchButton:Landroid/widget/ImageButton;

    if-nez v2, :cond_1b7

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v15

    :cond_1b7
    new-instance v12, Landroid/graphics/drawable/RippleDrawable;

    .line 140
    iget-boolean v3, v0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    if-eqz v3, :cond_1bf

    const/4 v3, -0x1

    goto :goto_1c1

    :cond_1bf
    const/high16 v3, -0x1000000

    :goto_1c1
    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    .line 139
    invoke-direct {v12, v3, v15, v15}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    check-cast v12, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v12}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 142
    iget-object v2, v0, Lcom/venter/filepicker/FilePicker;->searchButton:Landroid/widget/ImageButton;

    if-nez v2, :cond_1d5

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v15

    :cond_1d5
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7}, Lcom/venter/filepicker/FilePicker;->dp2px(F)I

    move-result v12

    invoke-direct {v0, v7}, Lcom/venter/filepicker/FilePicker;->dp2px(F)I

    move-result v14

    invoke-direct {v3, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    iget-object v2, v0, Lcom/venter/filepicker/FilePicker;->searchButton:Landroid/widget/ImageButton;

    if-nez v2, :cond_1ef

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v15

    :cond_1ef
    check-cast v2, Landroid/view/View;

    invoke-direct {v0, v11}, Lcom/venter/filepicker/FilePicker;->dp2px(F)I

    move-result v3

    .line 486
    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 144
    iget-object v2, v0, Lcom/venter/filepicker/FilePicker;->searchButton:Landroid/widget/ImageButton;

    if-nez v2, :cond_200

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v15

    :cond_200
    new-instance v3, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda5;

    invoke-direct {v3, v0}, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda5;-><init>(Lcom/venter/filepicker/FilePicker;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    new-instance v2, Landroid/widget/ImageButton;

    iget-object v3, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 149
    iget-object v3, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    sget v12, Lcom/venter/filepicker/R$drawable;->staggeredgrid:I

    invoke-static {v3, v12}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    .line 150
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 151
    iget-object v12, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    sget v14, Lcom/venter/filepicker/R$drawable;->list:I

    invoke-static {v12, v14}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    .line 152
    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v12, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 153
    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 154
    new-instance v1, Landroid/graphics/drawable/RippleDrawable;

    .line 155
    iget-boolean v14, v0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    if-eqz v14, :cond_237

    const/16 v16, -0x1

    goto :goto_239

    :cond_237
    const/high16 v16, -0x1000000

    :goto_239
    invoke-static/range {v16 .. v16}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v14

    .line 154
    invoke-direct {v1, v14, v15, v15}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v1}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 157
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7}, Lcom/venter/filepicker/FilePicker;->dp2px(F)I

    move-result v14

    invoke-direct {v0, v7}, Lcom/venter/filepicker/FilePicker;->dp2px(F)I

    move-result v7

    invoke-direct {v1, v14, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v2, v1}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    move-object v1, v2

    check-cast v1, Landroid/view/View;

    invoke-direct {v0, v11}, Lcom/venter/filepicker/FilePicker;->dp2px(F)I

    move-result v7

    .line 488
    invoke-virtual {v1, v7, v7, v7, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 159
    new-instance v7, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda6;

    invoke-direct {v7, v2, v0, v12, v3}, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda6;-><init>(Landroid/widget/ImageButton;Lcom/venter/filepicker/FilePicker;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v7}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 168
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 169
    iget-object v1, v0, Lcom/venter/filepicker/FilePicker;->searchEditText:Landroid/widget/EditText;

    if-nez v1, :cond_274

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v15

    :cond_274
    check-cast v1, Landroid/view/View;

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 170
    iget-object v1, v0, Lcom/venter/filepicker/FilePicker;->pathScrollView:Landroid/widget/HorizontalScrollView;

    if-nez v1, :cond_281

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v15

    :cond_281
    check-cast v1, Landroid/view/View;

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 171
    iget-object v1, v0, Lcom/venter/filepicker/FilePicker;->searchButton:Landroid/widget/ImageButton;

    if-nez v1, :cond_28e

    invoke-static/range {v17 .. v17}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v15

    :cond_28e
    check-cast v1, Landroid/view/View;

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 172
    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 174
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    new-instance v1, Landroid/view/View;

    iget-object v2, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 177
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    .line 178
    invoke-direct {v0, v3}, Lcom/venter/filepicker/FilePicker;->dp2px(F)I

    move-result v6

    const/4 v3, -0x1

    .line 177
    invoke-direct {v2, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    iget-boolean v2, v0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    const-string v3, "#FF303030"

    const-string v6, "#FFE9E9E9"

    if-eqz v2, :cond_2be

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    goto :goto_2c2

    .line 181
    :cond_2be
    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    .line 179
    :goto_2c2
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 183
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 185
    new-instance v1, Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/venter/filepicker/FilePicker;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    .line 186
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    const/4 v9, -0x1

    invoke-direct {v2, v9, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    iget-object v1, v0, Lcom/venter/filepicker/FilePicker;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    const-string v2, "recycleView"

    if-nez v1, :cond_2e9

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v15

    :cond_2e9
    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {v0, v7}, Lcom/venter/filepicker/FilePicker;->dp2px(F)I

    move-result v8

    invoke-direct {v0, v7}, Lcom/venter/filepicker/FilePicker;->dp2px(F)I

    move-result v7

    const/4 v9, 0x0

    invoke-virtual {v1, v8, v9, v7, v9}, Landroidx/recyclerview/widget/RecyclerView;->setPadding(IIII)V

    .line 190
    iget-object v1, v0, Lcom/venter/filepicker/FilePicker;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v1, :cond_2ff

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v15

    :cond_2ff
    check-cast v1, Landroid/view/View;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 192
    new-instance v1, Landroid/view/View;

    iget-object v2, v0, Lcom/venter/filepicker/FilePicker;->context:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 193
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    .line 194
    invoke-direct {v0, v7}, Lcom/venter/filepicker/FilePicker;->dp2px(F)I

    move-result v7

    const/4 v8, -0x1

    .line 193
    invoke-direct {v2, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    iget-boolean v2, v0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    if-eqz v2, :cond_325

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    goto :goto_329

    .line 197
    :cond_325
    invoke-static {v6}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    .line 195
    :goto_329
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 199
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 201
    check-cast v5, Landroid/view/View;

    invoke-virtual {v4, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 203
    iget-boolean v1, v0, Lcom/venter/filepicker/FilePicker;->forPickingFolder:Z

    if-eqz v1, :cond_33e

    const v1, 0x104000a

    .line 205
    invoke-virtual {v4, v1, v15}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 208
    :cond_33e
    sget v1, Lcom/venter/filepicker/R$string;->go_back:I

    invoke-virtual {v4, v1, v15}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 209
    sget v1, Lcom/venter/filepicker/R$string;->go_home:I

    invoke-virtual {v4, v1, v15}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 211
    invoke-virtual {v4}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    iput-object v1, v0, Lcom/venter/filepicker/FilePicker;->dialog:Landroidx/appcompat/app/AlertDialog;

    .line 212
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 213
    iget-boolean v2, v0, Lcom/venter/filepicker/FilePicker;->isNightTheme:Z

    if-eqz v2, :cond_35f

    sget v2, Lcom/venter/filepicker/R$drawable;->dialog_night:I

    goto :goto_361

    :cond_35f
    sget v2, Lcom/venter/filepicker/R$drawable;->dialog:I

    .line 212
    :goto_361
    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 215
    iget-boolean v1, v0, Lcom/venter/filepicker/FilePicker;->forPickingFolder:Z

    if-eqz v1, :cond_37a

    .line 217
    iget-object v1, v0, Lcom/venter/filepicker/FilePicker;->dialog:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    new-instance v2, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda7;

    invoke-direct {v2, v0}, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda7;-><init>(Lcom/venter/filepicker/FilePicker;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 222
    :cond_37a
    iget-object v1, v0, Lcom/venter/filepicker/FilePicker;->dialog:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v2, -0x2

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    new-instance v2, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda8;

    invoke-direct {v2, v0}, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda8;-><init>(Lcom/venter/filepicker/FilePicker;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 226
    iget-object v1, v0, Lcom/venter/filepicker/FilePicker;->dialog:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v2, -0x3

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    new-instance v2, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda9;

    invoke-direct {v2, v0}, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda9;-><init>(Lcom/venter/filepicker/FilePicker;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x3

    .line 230
    invoke-static {v0, v15, v15, v1, v15}, Lcom/venter/filepicker/FilePicker;->goto$default(Lcom/venter/filepicker/FilePicker;Ljava/io/File;Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

###### Class com.venter.filepicker.FilePicker.BookmarkManager (com.venter.filepicker.FilePicker$BookmarkManager)
.class final Lcom/venter/filepicker/FilePicker$BookmarkManager;
.super Ljava/lang/Object;
.source "FilePicker.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/filepicker/FilePicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "BookmarkManager"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u000e\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0006J\u0011\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\r\u00a2\u0006\u0002\u0010\u000fJ\u000e\u0010\u0010\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\u0012J\u0006\u0010\u0013\u001a\u00020\nJ\u0006\u0010\u0014\u001a\u00020\u0012J\u001a\u0010\u0015\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\u00172\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0006H\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/venter/filepicker/FilePicker$BookmarkManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "bookmarksFile",
        "Ljava/io/File;",
        "bookmarksJsonArray",
        "Lcom/google/gson/JsonArray;",
        "add",
        "",
        "folder",
        "readBookmarksAsFileModelArray",
        "",
        "Lcom/venter/filepicker/FileModel;",
        "()[Lcom/venter/filepicker/FileModel;",
        "remove",
        "index",
        "",
        "save",
        "size",
        "write",
        "text",
        "",
        "file",
        "VenterFilePicker_release"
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
.field private final bookmarksFile:Ljava/io/File;

.field private bookmarksJsonArray:Lcom/google/gson/JsonArray;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 405
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 413
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v1, "bookmark.json"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/venter/filepicker/FilePicker$BookmarkManager;->bookmarksFile:Ljava/io/File;

    .line 416
    :try_start_15
    new-instance p1, Ljava/io/FileReader;

    invoke-direct {p1, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    check-cast p1, Ljava/io/Reader;

    invoke-static {p1}, Lcom/google/gson/JsonParser;->parseReader(Ljava/io/Reader;)Lcom/google/gson/JsonElement;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type com.google.gson.JsonArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/google/gson/JsonArray;
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_27} :catch_28

    goto :goto_39

    .line 418
    :catch_28
    iget-object p1, p0, Lcom/venter/filepicker/FilePicker$BookmarkManager;->bookmarksFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    const-string p1, "[]"

    .line 419
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$BookmarkManager;->bookmarksFile:Ljava/io/File;

    invoke-direct {p0, p1, v0}, Lcom/venter/filepicker/FilePicker$BookmarkManager;->write(Ljava/lang/String;Ljava/io/File;)V

    .line 420
    new-instance p1, Lcom/google/gson/JsonArray;

    invoke-direct {p1}, Lcom/google/gson/JsonArray;-><init>()V

    .line 415
    :goto_39
    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$BookmarkManager;->bookmarksJsonArray:Lcom/google/gson/JsonArray;

    return-void
.end method

.method private final write(Ljava/lang/String;Ljava/io/File;)V
    .registers 6

    .line 407
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 408
    new-instance p2, Ljava/io/BufferedOutputStream;

    check-cast v0, Ljava/io/OutputStream;

    invoke-direct {p2, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 409
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string/jumbo v1, "this as java.lang.String).getBytes(charset)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    array-length p1, p1

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1, p1}, Ljava/io/BufferedOutputStream;->write([BII)V

    .line 410
    invoke-virtual {p2}, Ljava/io/BufferedOutputStream;->flush()V

    .line 411
    invoke-virtual {p2}, Ljava/io/BufferedOutputStream;->close()V

    return-void
.end method


# virtual methods
.method public final add(Ljava/io/File;)V
    .registers 5

    const-string v0, "folder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 435
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_c

    return-void

    .line 436
    :cond_c
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 437
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$BookmarkManager;->bookmarksJsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "bookmarksJsonArray"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/google/gson/JsonElement;

    .line 439
    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    return-void

    .line 441
    :cond_32
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$BookmarkManager;->bookmarksJsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonArray;->add(Ljava/lang/String;)V

    .line 442
    invoke-virtual {p0}, Lcom/venter/filepicker/FilePicker$BookmarkManager;->save()V

    return-void
.end method

.method public final readBookmarksAsFileModelArray()[Lcom/venter/filepicker/FileModel;
    .registers 6

    .line 453
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$BookmarkManager;->bookmarksJsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->size()I

    move-result v0

    new-array v1, v0, [Lcom/venter/filepicker/FileModel;

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v0, :cond_25

    .line 454
    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/venter/filepicker/FilePicker$BookmarkManager;->bookmarksJsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v4, v2}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 455
    sget-object v4, Lcom/venter/filepicker/FileModel;->Companion:Lcom/venter/filepicker/FileModel$Companion;

    invoke-virtual {v4, v3}, Lcom/venter/filepicker/FileModel$Companion;->getFileModel(Ljava/io/File;)Lcom/venter/filepicker/FileModel;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_25
    return-object v1
.end method

.method public final remove(I)V
    .registers 3

    .line 447
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$BookmarkManager;->bookmarksJsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v0, p1}, Lcom/google/gson/JsonArray;->remove(I)Lcom/google/gson/JsonElement;

    .line 448
    invoke-virtual {p0}, Lcom/venter/filepicker/FilePicker$BookmarkManager;->save()V

    return-void
.end method

.method public final save()V
    .registers 3

    .line 430
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$BookmarkManager;->bookmarksJsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bookmarksJsonArray.toString()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/venter/filepicker/FilePicker$BookmarkManager;->bookmarksFile:Ljava/io/File;

    invoke-direct {p0, v0, v1}, Lcom/venter/filepicker/FilePicker$BookmarkManager;->write(Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method public final size()I
    .registers 2

    .line 425
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$BookmarkManager;->bookmarksJsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->size()I

    move-result v0

    return v0
.end method

###### Class com.venter.filepicker.FilePicker.AnonymousClass2 (com.venter.filepicker.FilePicker$showBookmarks$2)
.class public final Lcom/venter/filepicker/FilePicker$showBookmarks$2;
.super Ljava/lang/Object;
.source "FilePicker.kt"

# interfaces
.implements Lcom/venter/filepicker/OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/filepicker/FilePicker;->showBookmarks()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J#\u0010\u0002\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00052\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a2\u0006\u0002\u0010\t\u00a8\u0006\n"
    }
    d2 = {
        "com/venter/filepicker/FilePicker$showBookmarks$2",
        "Lcom/venter/filepicker/OnItemClickListener;",
        "onClick",
        "",
        "fileModelsArray",
        "",
        "Lcom/venter/filepicker/FileModel;",
        "position",
        "",
        "([Lcom/venter/filepicker/FileModel;I)V",
        "VenterFilePicker_release"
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
.field final synthetic $bookmarkDialog:Landroidx/appcompat/app/AlertDialog;

.field final synthetic this$0:Lcom/venter/filepicker/FilePicker;


# direct methods
.method constructor <init>(Landroidx/appcompat/app/AlertDialog;Lcom/venter/filepicker/FilePicker;)V
    .registers 3

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$2;->$bookmarkDialog:Landroidx/appcompat/app/AlertDialog;

    iput-object p2, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$2;->this$0:Lcom/venter/filepicker/FilePicker;

    .line 377
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick([Lcom/venter/filepicker/FileModel;I)V
    .registers 5

    const-string v0, "fileModelsArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 379
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$2;->$bookmarkDialog:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 380
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$2;->this$0:Lcom/venter/filepicker/FilePicker;

    new-instance v1, Ljava/io/File;

    aget-object p1, p1, p2

    invoke-virtual {p1}, Lcom/venter/filepicker/FileModel;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    const/4 p2, 0x2

    invoke-static {v0, v1, p1, p2, p1}, Lcom/venter/filepicker/FilePicker;->goto$default(Lcom/venter/filepicker/FilePicker;Ljava/io/File;Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

###### Class com.venter.filepicker.FilePicker.AnonymousClass3 (com.venter.filepicker.FilePicker$showBookmarks$3)
.class public final Lcom/venter/filepicker/FilePicker$showBookmarks$3;
.super Ljava/lang/Object;
.source "FilePicker.kt"

# interfaces
.implements Lcom/venter/filepicker/OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/filepicker/FilePicker;->showBookmarks()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J#\u0010\u0002\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00052\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a2\u0006\u0002\u0010\t\u00a8\u0006\n"
    }
    d2 = {
        "com/venter/filepicker/FilePicker$showBookmarks$3",
        "Lcom/venter/filepicker/OnItemLongClickListener;",
        "onLongClick",
        "",
        "fileModelsArray",
        "",
        "Lcom/venter/filepicker/FileModel;",
        "position",
        "",
        "([Lcom/venter/filepicker/FileModel;I)Z",
        "VenterFilePicker_release"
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
.field final synthetic $bookmarkDialog:Landroidx/appcompat/app/AlertDialog;

.field final synthetic this$0:Lcom/venter/filepicker/FilePicker;


# direct methods
.method public static synthetic $r8$lambda$om9fB8TR4vMa26nLpnVAZthhcC8(Lcom/venter/filepicker/FilePicker;ILandroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;I)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/venter/filepicker/FilePicker$showBookmarks$3;->onLongClick$lambda$0(Lcom/venter/filepicker/FilePicker;ILandroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method constructor <init>(Lcom/venter/filepicker/FilePicker;Landroidx/appcompat/app/AlertDialog;)V
    .registers 3

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$3;->this$0:Lcom/venter/filepicker/FilePicker;

    iput-object p2, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$3;->$bookmarkDialog:Landroidx/appcompat/app/AlertDialog;

    .line 383
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final onLongClick$lambda$0(Lcom/venter/filepicker/FilePicker;ILandroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;I)V
    .registers 5

    const-string/jumbo p3, "this$0"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 389
    invoke-static {p0}, Lcom/venter/filepicker/FilePicker;->access$getBookmarkManager$p(Lcom/venter/filepicker/FilePicker;)Lcom/venter/filepicker/FilePicker$BookmarkManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/venter/filepicker/FilePicker$BookmarkManager;->remove(I)V

    .line 390
    invoke-virtual {p2}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method


# virtual methods
.method public onLongClick([Lcom/venter/filepicker/FileModel;I)Z
    .registers 6

    const-string v0, "fileModelsArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 385
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$3;->this$0:Lcom/venter/filepicker/FilePicker;

    invoke-virtual {v1}, Lcom/venter/filepicker/FilePicker;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 386
    sget v1, Lcom/venter/filepicker/R$string;->delete_bookmark_alert:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 387
    aget-object p1, p1, p2

    invoke-virtual {p1}, Lcom/venter/filepicker/FileModel;->getPath()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 388
    iget-object p1, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$3;->this$0:Lcom/venter/filepicker/FilePicker;

    iget-object v1, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$3;->$bookmarkDialog:Landroidx/appcompat/app/AlertDialog;

    new-instance v2, Lcom/venter/filepicker/FilePicker$showBookmarks$3$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, p2, v1}, Lcom/venter/filepicker/FilePicker$showBookmarks$3$$ExternalSyntheticLambda0;-><init>(Lcom/venter/filepicker/FilePicker;ILandroidx/appcompat/app/AlertDialog;)V

    const p1, 0x104000a

    invoke-virtual {v0, p1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 393
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    .line 394
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 395
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$3;->this$0:Lcom/venter/filepicker/FilePicker;

    invoke-virtual {v0}, Lcom/venter/filepicker/FilePicker;->isNightTheme()Z

    move-result v0

    if-eqz v0, :cond_45

    sget v0, Lcom/venter/filepicker/R$drawable;->dialog_night:I

    goto :goto_47

    :cond_45
    sget v0, Lcom/venter/filepicker/R$drawable;->dialog:I

    .line 394
    :goto_47
    invoke-virtual {p2, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 397
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    const/4 p1, 0x1

    return p1
.end method

###### Class com.venter.filepicker.FilePicker$showBookmarks$3$$ExternalSyntheticLambda0 (com.venter.filepicker.FilePicker$showBookmarks$3$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/filepicker/FilePicker$showBookmarks$3$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/FilePicker;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroidx/appcompat/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/FilePicker;ILandroidx/appcompat/app/AlertDialog;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$3$$ExternalSyntheticLambda0;->f$0:Lcom/venter/filepicker/FilePicker;

    iput p2, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$3$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$3$$ExternalSyntheticLambda0;->f$2:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$3$$ExternalSyntheticLambda0;->f$0:Lcom/venter/filepicker/FilePicker;

    iget v1, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$3$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/venter/filepicker/FilePicker$showBookmarks$3$$ExternalSyntheticLambda0;->f$2:Landroidx/appcompat/app/AlertDialog;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/venter/filepicker/FilePicker$showBookmarks$3;->$r8$lambda$om9fB8TR4vMa26nLpnVAZthhcC8(Lcom/venter/filepicker/FilePicker;ILandroidx/appcompat/app/AlertDialog;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.filepicker.FilePicker$$ExternalSyntheticLambda0 (com.venter.filepicker.FilePicker$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/FilePicker;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/FilePicker;Landroid/widget/EditText;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda0;->f$0:Lcom/venter/filepicker/FilePicker;

    iput-object p2, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda0;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda0;->f$0:Lcom/venter/filepicker/FilePicker;

    iget-object v1, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda0;->f$1:Landroid/widget/EditText;

    invoke-static {v0, v1, p1, p2}, Lcom/venter/filepicker/FilePicker;->$r8$lambda$uvIgRlIwOqOtTg0vJni00zSZ33E(Lcom/venter/filepicker/FilePicker;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.filepicker.FilePicker$$ExternalSyntheticLambda1 (com.venter.filepicker.FilePicker$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/FilePicker;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/FilePicker;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda1;->f$0:Lcom/venter/filepicker/FilePicker;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda1;->f$0:Lcom/venter/filepicker/FilePicker;

    invoke-static {v0, p1}, Lcom/venter/filepicker/FilePicker;->$r8$lambda$0equ_d7LoSDYtN942QINX5-1wQk(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.filepicker.FilePicker$$ExternalSyntheticLambda2 (com.venter.filepicker.FilePicker$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/FilePicker;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/FilePicker;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda2;->f$0:Lcom/venter/filepicker/FilePicker;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda2;->f$0:Lcom/venter/filepicker/FilePicker;

    invoke-static {v0}, Lcom/venter/filepicker/FilePicker;->$r8$lambda$cm8b8V-TNnycG8gMl1nmRVSl7CM(Lcom/venter/filepicker/FilePicker;)V

    return-void
.end method

###### Class com.venter.filepicker.FilePicker$$ExternalSyntheticLambda3 (com.venter.filepicker.FilePicker$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/FilePicker;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/FilePicker;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda3;->f$0:Lcom/venter/filepicker/FilePicker;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda3;->f$0:Lcom/venter/filepicker/FilePicker;

    invoke-static {v0, p1}, Lcom/venter/filepicker/FilePicker;->$r8$lambda$fafqut6cU2fM8Q6pYSS_VuzmwWw(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.filepicker.FilePicker$$ExternalSyntheticLambda4 (com.venter.filepicker.FilePicker$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/FilePicker;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/FilePicker;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda4;->f$0:Lcom/venter/filepicker/FilePicker;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda4;->f$0:Lcom/venter/filepicker/FilePicker;

    invoke-static {v0, p1}, Lcom/venter/filepicker/FilePicker;->$r8$lambda$lJ1IYaawmeqGy-GJdN5jw-W05SU(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.filepicker.FilePicker$$ExternalSyntheticLambda5 (com.venter.filepicker.FilePicker$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/FilePicker;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/FilePicker;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda5;->f$0:Lcom/venter/filepicker/FilePicker;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda5;->f$0:Lcom/venter/filepicker/FilePicker;

    invoke-static {v0, p1}, Lcom/venter/filepicker/FilePicker;->$r8$lambda$e8c5nR8Rd8defeNRRaK_6j0OBkc(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.filepicker.FilePicker$$ExternalSyntheticLambda6 (com.venter.filepicker.FilePicker$$ExternalSyntheticLambda6)
.class public final synthetic Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/ImageButton;

.field public final synthetic f$1:Lcom/venter/filepicker/FilePicker;

.field public final synthetic f$2:Landroid/graphics/drawable/Drawable;

.field public final synthetic f$3:Landroid/graphics/drawable/Drawable;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/ImageButton;Lcom/venter/filepicker/FilePicker;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda6;->f$0:Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda6;->f$1:Lcom/venter/filepicker/FilePicker;

    iput-object p3, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda6;->f$2:Landroid/graphics/drawable/Drawable;

    iput-object p4, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda6;->f$3:Landroid/graphics/drawable/Drawable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda6;->f$0:Landroid/widget/ImageButton;

    iget-object v1, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda6;->f$1:Lcom/venter/filepicker/FilePicker;

    iget-object v2, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda6;->f$2:Landroid/graphics/drawable/Drawable;

    iget-object v3, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda6;->f$3:Landroid/graphics/drawable/Drawable;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/venter/filepicker/FilePicker;->$r8$lambda$7P5kZvggVTSmCi7fyzvmN91o4fE(Landroid/widget/ImageButton;Lcom/venter/filepicker/FilePicker;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.filepicker.FilePicker$$ExternalSyntheticLambda7 (com.venter.filepicker.FilePicker$$ExternalSyntheticLambda7)
.class public final synthetic Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/FilePicker;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/FilePicker;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda7;->f$0:Lcom/venter/filepicker/FilePicker;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda7;->f$0:Lcom/venter/filepicker/FilePicker;

    invoke-static {v0, p1}, Lcom/venter/filepicker/FilePicker;->$r8$lambda$RZ8d2SRDk9ypRWfNm7EUNmDySvc(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.filepicker.FilePicker$$ExternalSyntheticLambda8 (com.venter.filepicker.FilePicker$$ExternalSyntheticLambda8)
.class public final synthetic Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/FilePicker;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/FilePicker;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda8;->f$0:Lcom/venter/filepicker/FilePicker;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda8;->f$0:Lcom/venter/filepicker/FilePicker;

    invoke-static {v0, p1}, Lcom/venter/filepicker/FilePicker;->$r8$lambda$1O-Js47ldpcsV2LD2DhoHxeHafs(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.filepicker.FilePicker$$ExternalSyntheticLambda9 (com.venter.filepicker.FilePicker$$ExternalSyntheticLambda9)
.class public final synthetic Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/FilePicker;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/FilePicker;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda9;->f$0:Lcom/venter/filepicker/FilePicker;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$$ExternalSyntheticLambda9;->f$0:Lcom/venter/filepicker/FilePicker;

    invoke-static {v0, p1}, Lcom/venter/filepicker/FilePicker;->$r8$lambda$rBX2zE3I6q_995fstKIS8X5DeJI(Lcom/venter/filepicker/FilePicker;Landroid/view/View;)V

    return-void
.end method

###### Class com.venter.filepicker.FilePicker$goto$$inlined$sortBy$1 (com.venter.filepicker.FilePicker$goto$$inlined$sortBy$1)
.class public final Lcom/venter/filepicker/FilePicker$goto$$inlined$sortBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/filepicker/FilePicker;->goto(Ljava/io/File;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 FilePicker.kt\ncom/venter/filepicker/FilePicker\n*L\n1#1,328:1\n290#2:329\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u0002H\n\u00a2\u0006\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "<anonymous>",
        "",
        "T",
        "a",
        "kotlin.jvm.PlatformType",
        "b",
        "compare",
        "(Ljava/lang/Object;Ljava/lang/Object;)I",
        "kotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2"
    }
    k = 0x3
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 102
    check-cast p1, Ljava/io/File;

    .line 329
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    .line 102
    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Ljava/io/File;

    .line 329
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    .line 102
    check-cast p2, Ljava/lang/Comparable;

    invoke-static {p1, p2}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class com.venter.filepicker.FilePicker$goto$fileAdapter$1 (com.venter.filepicker.FilePicker$goto$fileAdapter$1)
.class public final Lcom/venter/filepicker/FilePicker$goto$fileAdapter$1;
.super Ljava/lang/Object;
.source "FilePicker.kt"

# interfaces
.implements Lcom/venter/filepicker/OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/filepicker/FilePicker;->goto(Ljava/io/File;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J#\u0010\u0002\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00052\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a2\u0006\u0002\u0010\t\u00a8\u0006\n"
    }
    d2 = {
        "com/venter/filepicker/FilePicker$goto$fileAdapter$1",
        "Lcom/venter/filepicker/OnItemClickListener;",
        "onClick",
        "",
        "fileModelsArray",
        "",
        "Lcom/venter/filepicker/FileModel;",
        "position",
        "",
        "([Lcom/venter/filepicker/FileModel;I)V",
        "VenterFilePicker_release"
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
.field final synthetic this$0:Lcom/venter/filepicker/FilePicker;


# direct methods
.method constructor <init>(Lcom/venter/filepicker/FilePicker;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$1;->this$0:Lcom/venter/filepicker/FilePicker;

    .line 314
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick([Lcom/venter/filepicker/FileModel;I)V
    .registers 6

    const-string v0, "fileModelsArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 316
    aget-object v0, p1, p2

    invoke-virtual {v0}, Lcom/venter/filepicker/FileModel;->getType()Lcom/venter/filepicker/FileType;

    move-result-object v0

    sget-object v1, Lcom/venter/filepicker/FileType;->FOLDER:Lcom/venter/filepicker/FileType;

    if-ne v0, v1, :cond_22

    .line 318
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$1;->this$0:Lcom/venter/filepicker/FilePicker;

    new-instance v1, Ljava/io/File;

    aget-object p1, p1, p2

    invoke-virtual {p1}, Lcom/venter/filepicker/FileModel;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x2

    const/4 p2, 0x0

    invoke-static {v0, v1, p2, p1, p2}, Lcom/venter/filepicker/FilePicker;->goto$default(Lcom/venter/filepicker/FilePicker;Ljava/io/File;Ljava/lang/String;ILjava/lang/Object;)V

    goto :goto_49

    .line 322
    :cond_22
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$1;->this$0:Lcom/venter/filepicker/FilePicker;

    invoke-virtual {v0}, Lcom/venter/filepicker/FilePicker;->getForPickingFolder()Z

    move-result v0

    if-nez v0, :cond_49

    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$1;->this$0:Lcom/venter/filepicker/FilePicker;

    invoke-virtual {v0}, Lcom/venter/filepicker/FilePicker;->getOnSelectedListener()Lcom/venter/filepicker/OnSelectedListener;

    move-result-object v0

    if-eqz v0, :cond_49

    iget-object v1, p0, Lcom/venter/filepicker/FilePicker$goto$fileAdapter$1;->this$0:Lcom/venter/filepicker/FilePicker;

    invoke-virtual {v1}, Lcom/venter/filepicker/FilePicker;->getDialog()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 323
    new-instance v2, Ljava/io/File;

    aget-object p1, p1, p2

    invoke-virtual {p1}, Lcom/venter/filepicker/FileModel;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 322
    invoke-interface {v0, v1, v2}, Lcom/venter/filepicker/OnSelectedListener;->run(Landroidx/appcompat/app/AlertDialog;Ljava/io/File;)V

    :cond_49
    :goto_49
    return-void
.end method

###### Class com.venter.filepicker.FilePicker$show$$inlined$addTextChangedListener$default$1 (com.venter.filepicker.FilePicker$show$$inlined$addTextChangedListener$default$1)
.class public final Lcom/venter/filepicker/FilePicker$show$$inlined$addTextChangedListener$default$1;
.super Ljava/lang/Object;
.source "TextView.kt"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/filepicker/FilePicker;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTextView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TextView.kt\nandroidx/core/widget/TextViewKt$addTextChangedListener$textWatcher$1\n+ 2 FilePicker.kt\ncom/venter/filepicker/FilePicker\n+ 3 TextView.kt\nandroidx/core/widget/TextViewKt$addTextChangedListener$1\n+ 4 TextView.kt\nandroidx/core/widget/TextViewKt$addTextChangedListener$2\n*L\n1#1,97:1\n85#2,3:98\n71#3:101\n77#4:102\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\r\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0012\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J*\u0010\u0006\u001a\u00020\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\n2\u0006\u0010\u000c\u001a\u00020\nH\u0016J*\u0010\r\u001a\u00020\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000e\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\nH\u0016\u00a8\u0006\u000f\u00b8\u0006\u0000"
    }
    d2 = {
        "androidx/core/widget/TextViewKt$addTextChangedListener$textWatcher$1",
        "Landroid/text/TextWatcher;",
        "afterTextChanged",
        "",
        "s",
        "Landroid/text/Editable;",
        "beforeTextChanged",
        "text",
        "",
        "start",
        "",
        "count",
        "after",
        "onTextChanged",
        "before",
        "core-ktx_release"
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
.field final synthetic this$0:Lcom/venter/filepicker/FilePicker;


# direct methods
.method public constructor <init>(Lcom/venter/filepicker/FilePicker;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/filepicker/FilePicker$show$$inlined$addTextChangedListener$default$1;->this$0:Lcom/venter/filepicker/FilePicker;

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 4

    .line 98
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$show$$inlined$addTextChangedListener$default$1;->this$0:Lcom/venter/filepicker/FilePicker;

    invoke-static {v0}, Lcom/venter/filepicker/FilePicker;->access$getSearchEditText$p(Lcom/venter/filepicker/FilePicker;)Landroid/widget/EditText;

    move-result-object v0

    if-nez v0, :cond_e

    const-string v0, "searchEditText"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_e
    invoke-virtual {v0}, Landroid/widget/EditText;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2b

    .line 99
    iget-object v0, p0, Lcom/venter/filepicker/FilePicker$show$$inlined$addTextChangedListener$default$1;->this$0:Lcom/venter/filepicker/FilePicker;

    invoke-static {v0}, Lcom/venter/filepicker/FilePicker;->access$getCurrectFolder$p(Lcom/venter/filepicker/FilePicker;)Ljava/io/File;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/venter/filepicker/FilePicker;->access$goto(Lcom/venter/filepicker/FilePicker;Ljava/io/File;Ljava/lang/String;)V

    :cond_2b
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method
