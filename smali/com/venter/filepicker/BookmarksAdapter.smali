###### Class com.venter.filepicker.BookmarksAdapter (com.venter.filepicker.BookmarksAdapter)
.class public final Lcom/venter/filepicker/BookmarksAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "BookmarksAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0018B+\u0012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0002\u0010\u000cJ\u0008\u0010\u000e\u001a\u00020\u000fH\u0016J\u0018\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00022\u0006\u0010\u0013\u001a\u00020\u000fH\u0016J\u0018\u0010\u0014\u001a\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u000fH\u0016R\u0016\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\rR\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/venter/filepicker/BookmarksAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;",
        "fileModelsArray",
        "",
        "Lcom/venter/filepicker/FileModel;",
        "isNightMode",
        "",
        "onItemClickListener",
        "Lcom/venter/filepicker/OnItemClickListener;",
        "onItemLongClickListener",
        "Lcom/venter/filepicker/OnItemLongClickListener;",
        "([Lcom/venter/filepicker/FileModel;ZLcom/venter/filepicker/OnItemClickListener;Lcom/venter/filepicker/OnItemLongClickListener;)V",
        "[Lcom/venter/filepicker/FileModel;",
        "getItemCount",
        "",
        "onBindViewHolder",
        "",
        "holder",
        "position",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "ViewHolder",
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
.field private final fileModelsArray:[Lcom/venter/filepicker/FileModel;

.field private final isNightMode:Z

.field private final onItemClickListener:Lcom/venter/filepicker/OnItemClickListener;

.field private final onItemLongClickListener:Lcom/venter/filepicker/OnItemLongClickListener;


# direct methods
.method public static synthetic $r8$lambda$s8ugtUCKuwkJNmkmk2Eb7599nkU(Lcom/venter/filepicker/BookmarksAdapter;ILandroid/view/View;)Z
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/filepicker/BookmarksAdapter;->onBindViewHolder$lambda$1(Lcom/venter/filepicker/BookmarksAdapter;ILandroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$wRrLd5kGgcSSsvIZUJGatyFTRlg(Lcom/venter/filepicker/BookmarksAdapter;ILandroid/view/View;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/filepicker/BookmarksAdapter;->onBindViewHolder$lambda$0(Lcom/venter/filepicker/BookmarksAdapter;ILandroid/view/View;)V

    return-void
.end method

.method public constructor <init>([Lcom/venter/filepicker/FileModel;ZLcom/venter/filepicker/OnItemClickListener;Lcom/venter/filepicker/OnItemLongClickListener;)V
    .registers 6

    const-string v0, "fileModelsArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemClickListener"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemLongClickListener"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/venter/filepicker/BookmarksAdapter;->fileModelsArray:[Lcom/venter/filepicker/FileModel;

    .line 17
    iput-boolean p2, p0, Lcom/venter/filepicker/BookmarksAdapter;->isNightMode:Z

    .line 18
    iput-object p3, p0, Lcom/venter/filepicker/BookmarksAdapter;->onItemClickListener:Lcom/venter/filepicker/OnItemClickListener;

    .line 19
    iput-object p4, p0, Lcom/venter/filepicker/BookmarksAdapter;->onItemLongClickListener:Lcom/venter/filepicker/OnItemLongClickListener;

    return-void
.end method

.method private static final onBindViewHolder$lambda$0(Lcom/venter/filepicker/BookmarksAdapter;ILandroid/view/View;)V
    .registers 3

    const-string/jumbo p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    iget-object p2, p0, Lcom/venter/filepicker/BookmarksAdapter;->onItemClickListener:Lcom/venter/filepicker/OnItemClickListener;

    iget-object p0, p0, Lcom/venter/filepicker/BookmarksAdapter;->fileModelsArray:[Lcom/venter/filepicker/FileModel;

    invoke-interface {p2, p0, p1}, Lcom/venter/filepicker/OnItemClickListener;->onClick([Lcom/venter/filepicker/FileModel;I)V

    return-void
.end method

.method private static final onBindViewHolder$lambda$1(Lcom/venter/filepicker/BookmarksAdapter;ILandroid/view/View;)Z
    .registers 3

    const-string/jumbo p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    iget-object p2, p0, Lcom/venter/filepicker/BookmarksAdapter;->onItemLongClickListener:Lcom/venter/filepicker/OnItemLongClickListener;

    iget-object p0, p0, Lcom/venter/filepicker/BookmarksAdapter;->fileModelsArray:[Lcom/venter/filepicker/FileModel;

    invoke-interface {p2, p0, p1}, Lcom/venter/filepicker/OnItemLongClickListener;->onLongClick([Lcom/venter/filepicker/FileModel;I)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public getItemCount()I
    .registers 2

    .line 78
    iget-object v0, p0, Lcom/venter/filepicker/BookmarksAdapter;->fileModelsArray:[Lcom/venter/filepicker/FileModel;

    array-length v0, v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 3

    .line 16
    check-cast p1, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/venter/filepicker/BookmarksAdapter;->onBindViewHolder(Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;I)V
    .registers 5

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    invoke-virtual {p1}, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->getTextView()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/filepicker/BookmarksAdapter;->fileModelsArray:[Lcom/venter/filepicker/FileModel;

    aget-object v1, v1, p2

    invoke-virtual {v1}, Lcom/venter/filepicker/FileModel;->getName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 66
    invoke-virtual {p1}, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->getPathView()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/filepicker/BookmarksAdapter;->fileModelsArray:[Lcom/venter/filepicker/FileModel;

    aget-object v1, v1, p2

    invoke-virtual {v1}, Lcom/venter/filepicker/FileModel;->getPath()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 68
    invoke-virtual {p1}, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->getContainerLayout()Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Lcom/venter/filepicker/BookmarksAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2}, Lcom/venter/filepicker/BookmarksAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/venter/filepicker/BookmarksAdapter;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    invoke-virtual {p1}, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->getContainerLayout()Landroid/widget/LinearLayout;

    move-result-object p1

    new-instance v0, Lcom/venter/filepicker/BookmarksAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2}, Lcom/venter/filepicker/BookmarksAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/venter/filepicker/BookmarksAdapter;I)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .registers 3

    .line 16
    invoke-virtual {p0, p1, p2}, Lcom/venter/filepicker/BookmarksAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;
    .registers 5

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/venter/filepicker/R$layout;->bookmark_item:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 61
    new-instance p2, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;

    const-string v0, "root"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/venter/filepicker/BookmarksAdapter;->isNightMode:Z

    invoke-direct {p2, p1, v0}, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;-><init>(Landroid/view/View;Z)V

    return-object p2
.end method

###### Class com.venter.filepicker.BookmarksAdapter.ViewHolder (com.venter.filepicker.BookmarksAdapter$ViewHolder)
.class public final Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "BookmarksAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/filepicker/BookmarksAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0000\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u000e\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0019R\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001a\u0010\u0013\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0010\"\u0004\u0008\u0015\u0010\u0012\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "parent",
        "Landroid/view/View;",
        "isNightMode",
        "",
        "(Landroid/view/View;Z)V",
        "containerLayout",
        "Landroid/widget/LinearLayout;",
        "getContainerLayout",
        "()Landroid/widget/LinearLayout;",
        "setContainerLayout",
        "(Landroid/widget/LinearLayout;)V",
        "pathView",
        "Landroid/widget/TextView;",
        "getPathView",
        "()Landroid/widget/TextView;",
        "setPathView",
        "(Landroid/widget/TextView;)V",
        "textView",
        "getTextView",
        "setTextView",
        "dp2px",
        "",
        "dpValue",
        "",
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
.field private containerLayout:Landroid/widget/LinearLayout;

.field private pathView:Landroid/widget/TextView;

.field private textView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;Z)V
    .registers 10

    const-string v0, "parent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 35
    sget v0, Lcom/venter/filepicker/R$id;->root:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "parent.findViewById(R.id.root)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->containerLayout:Landroid/widget/LinearLayout;

    const/high16 v0, 0x41a00000    # 20.0f

    .line 37
    invoke-virtual {p0, v0}, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->dp2px(F)I

    move-result v0

    int-to-float v0, v0

    const/16 v1, 0x8

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v2, 0x1

    aput v0, v1, v2

    const/4 v2, 0x2

    aput v0, v1, v2

    const/4 v2, 0x3

    aput v0, v1, v2

    const/4 v2, 0x4

    aput v0, v1, v2

    const/4 v2, 0x5

    aput v0, v1, v2

    const/4 v2, 0x6

    aput v0, v1, v2

    const/4 v2, 0x7

    aput v0, v1, v2

    .line 39
    new-instance v0, Landroid/graphics/drawable/shapes/RoundRectShape;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroid/graphics/drawable/shapes/RoundRectShape;-><init>([FLandroid/graphics/RectF;[F)V

    .line 40
    new-instance v1, Landroid/graphics/drawable/ShapeDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/ShapeDrawable;-><init>()V

    .line 41
    check-cast v0, Landroid/graphics/drawable/shapes/Shape;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/ShapeDrawable;->setShape(Landroid/graphics/drawable/shapes/Shape;)V

    .line 42
    invoke-virtual {v1}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    const/4 v3, -0x1

    if-eqz p2, :cond_58

    const-string v4, "#232323"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    goto :goto_59

    :cond_58
    move v4, v3

    :goto_59
    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 43
    invoke-virtual {v1}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 45
    iget-object v0, p0, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->containerLayout:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/graphics/drawable/RippleDrawable;

    const/high16 v5, -0x1000000

    if-eqz p2, :cond_6f

    move v6, v3

    goto :goto_70

    :cond_6f
    move v6, v5

    .line 46
    :goto_70
    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    .line 47
    check-cast v1, Landroid/graphics/drawable/Drawable;

    .line 45
    invoke-direct {v4, v6, v1, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    check-cast v4, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 50
    sget v0, Lcom/venter/filepicker/R$id;->text_view:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "parent.findViewById(R.id.text_view)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    if-eqz p2, :cond_90

    goto :goto_91

    :cond_90
    move v3, v5

    .line 51
    :goto_91
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 53
    sget p2, Lcom/venter/filepicker/R$id;->path_view:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string p2, "parent.findViewById(R.id.path_view)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->pathView:Landroid/widget/TextView;

    const p2, -0x777778

    .line 54
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method public final dp2px(F)I
    .registers 3

    .line 30
    iget-object v0, p0, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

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

.method public final getContainerLayout()Landroid/widget/LinearLayout;
    .registers 2

    .line 25
    iget-object v0, p0, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->containerLayout:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public final getPathView()Landroid/widget/TextView;
    .registers 2

    .line 27
    iget-object v0, p0, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->pathView:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getTextView()Landroid/widget/TextView;
    .registers 2

    .line 26
    iget-object v0, p0, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    return-object v0
.end method

.method public final setContainerLayout(Landroid/widget/LinearLayout;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    iput-object p1, p0, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->containerLayout:Landroid/widget/LinearLayout;

    return-void
.end method

.method public final setPathView(Landroid/widget/TextView;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    iput-object p1, p0, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->pathView:Landroid/widget/TextView;

    return-void
.end method

.method public final setTextView(Landroid/widget/TextView;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    iput-object p1, p0, Lcom/venter/filepicker/BookmarksAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    return-void
.end method

###### Class com.venter.filepicker.BookmarksAdapter$$ExternalSyntheticLambda0 (com.venter.filepicker.BookmarksAdapter$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/filepicker/BookmarksAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/BookmarksAdapter;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/BookmarksAdapter;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/BookmarksAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/venter/filepicker/BookmarksAdapter;

    iput p2, p0, Lcom/venter/filepicker/BookmarksAdapter$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/filepicker/BookmarksAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/venter/filepicker/BookmarksAdapter;

    iget v1, p0, Lcom/venter/filepicker/BookmarksAdapter$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/venter/filepicker/BookmarksAdapter;->$r8$lambda$wRrLd5kGgcSSsvIZUJGatyFTRlg(Lcom/venter/filepicker/BookmarksAdapter;ILandroid/view/View;)V

    return-void
.end method

###### Class com.venter.filepicker.BookmarksAdapter$$ExternalSyntheticLambda1 (com.venter.filepicker.BookmarksAdapter$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/filepicker/BookmarksAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/BookmarksAdapter;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/BookmarksAdapter;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/BookmarksAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/venter/filepicker/BookmarksAdapter;

    iput p2, p0, Lcom/venter/filepicker/BookmarksAdapter$$ExternalSyntheticLambda1;->f$1:I

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 4

    iget-object v0, p0, Lcom/venter/filepicker/BookmarksAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/venter/filepicker/BookmarksAdapter;

    iget v1, p0, Lcom/venter/filepicker/BookmarksAdapter$$ExternalSyntheticLambda1;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/venter/filepicker/BookmarksAdapter;->$r8$lambda$s8ugtUCKuwkJNmkmk2Eb7599nkU(Lcom/venter/filepicker/BookmarksAdapter;ILandroid/view/View;)Z

    move-result p1

    return p1
.end method
