###### Class com.venter.filepicker.FileAdapter (com.venter.filepicker.FileAdapter)
.class public final Lcom/venter/filepicker/FileAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "FileAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/filepicker/FileAdapter$ViewHolder;,
        Lcom/venter/filepicker/FileAdapter$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/venter/filepicker/FileAdapter$ViewHolder;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0019B5\u0012\u0008\u0008\u0002\u0010\u0003\u001a\u00020\u0004\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006\u0012\u0006\u0010\u0008\u001a\u00020\u0004\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u0006\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0002\u0010\rJ\u0008\u0010\u000f\u001a\u00020\u0010H\u0016J\u0018\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u00022\u0006\u0010\u0014\u001a\u00020\u0010H\u0016J\u0018\u0010\u0015\u001a\u00020\u00022\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u0010H\u0016R\u0016\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u000eR\u000e\u0010\u0008\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/venter/filepicker/FileAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/venter/filepicker/FileAdapter$ViewHolder;",
        "isStaggeredGrid",
        "",
        "fileModelsArray",
        "",
        "Lcom/venter/filepicker/FileModel;",
        "isNightMode",
        "onItemClickListener",
        "Lcom/venter/filepicker/OnItemClickListener;",
        "onItemLongClickListener",
        "Lcom/venter/filepicker/OnItemLongClickListener;",
        "(Z[Lcom/venter/filepicker/FileModel;ZLcom/venter/filepicker/OnItemClickListener;Lcom/venter/filepicker/OnItemLongClickListener;)V",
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

.field private final isStaggeredGrid:Z

.field private final onItemClickListener:Lcom/venter/filepicker/OnItemClickListener;

.field private final onItemLongClickListener:Lcom/venter/filepicker/OnItemLongClickListener;


# direct methods
.method public static synthetic $r8$lambda$0ckf4z5RlZqjE9F-C0p9a8rvWRs(Lcom/venter/filepicker/FileAdapter$ViewHolder;Landroid/graphics/Bitmap;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/filepicker/FileAdapter;->onBindViewHolder$lambda$1$lambda$0(Lcom/venter/filepicker/FileAdapter$ViewHolder;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Jw49b4cjMqyUSOJ28i9DYvTULhg(Lcom/venter/filepicker/FileAdapter;ILandroid/view/View;)Z
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/filepicker/FileAdapter;->onBindViewHolder$lambda$3(Lcom/venter/filepicker/FileAdapter;ILandroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$XgZ9W1zz57hObxJ35ulB5xCM-80(Lcom/venter/filepicker/FileAdapter;ILcom/venter/filepicker/FileAdapter$ViewHolder;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/filepicker/FileAdapter;->onBindViewHolder$lambda$1(Lcom/venter/filepicker/FileAdapter;ILcom/venter/filepicker/FileAdapter$ViewHolder;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uq_kRwz7Em3n__0IggQNgQTvpig(Lcom/venter/filepicker/FileAdapter;ILandroid/view/View;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/filepicker/FileAdapter;->onBindViewHolder$lambda$2(Lcom/venter/filepicker/FileAdapter;ILandroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Z[Lcom/venter/filepicker/FileModel;ZLcom/venter/filepicker/OnItemClickListener;Lcom/venter/filepicker/OnItemLongClickListener;)V
    .registers 7

    const-string v0, "fileModelsArray"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemClickListener"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemLongClickListener"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 23
    iput-boolean p1, p0, Lcom/venter/filepicker/FileAdapter;->isStaggeredGrid:Z

    .line 24
    iput-object p2, p0, Lcom/venter/filepicker/FileAdapter;->fileModelsArray:[Lcom/venter/filepicker/FileModel;

    .line 25
    iput-boolean p3, p0, Lcom/venter/filepicker/FileAdapter;->isNightMode:Z

    .line 26
    iput-object p4, p0, Lcom/venter/filepicker/FileAdapter;->onItemClickListener:Lcom/venter/filepicker/OnItemClickListener;

    .line 27
    iput-object p5, p0, Lcom/venter/filepicker/FileAdapter;->onItemLongClickListener:Lcom/venter/filepicker/OnItemLongClickListener;

    return-void
.end method

.method public synthetic constructor <init>(Z[Lcom/venter/filepicker/FileModel;ZLcom/venter/filepicker/OnItemClickListener;Lcom/venter/filepicker/OnItemLongClickListener;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 14

    and-int/lit8 p6, p6, 0x1

    if-eqz p6, :cond_5

    const/4 p1, 0x0

    :cond_5
    move v1, p1

    move-object v0, p0

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 23
    invoke-direct/range {v0 .. v5}, Lcom/venter/filepicker/FileAdapter;-><init>(Z[Lcom/venter/filepicker/FileModel;ZLcom/venter/filepicker/OnItemClickListener;Lcom/venter/filepicker/OnItemLongClickListener;)V

    return-void
.end method

.method private static final onBindViewHolder$lambda$1(Lcom/venter/filepicker/FileAdapter;ILcom/venter/filepicker/FileAdapter$ViewHolder;)V
    .registers 4

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$holder"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 102
    :try_start_b
    iget-object p0, p0, Lcom/venter/filepicker/FileAdapter;->fileModelsArray:[Lcom/venter/filepicker/FileModel;

    aget-object p0, p0, p1

    invoke-virtual {p0}, Lcom/venter/filepicker/FileModel;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    const-string p1, "decodeFile(fileModelsArray[position].path)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result p1

    const/high16 v0, 0x6400000

    if-ge p1, v0, :cond_31

    .line 105
    invoke-virtual {p2}, Lcom/venter/filepicker/FileAdapter$ViewHolder;->getIconView()Landroid/widget/ImageView;

    move-result-object p1

    new-instance v0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2, p0}, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/venter/filepicker/FileAdapter$ViewHolder;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    goto :goto_37

    .line 104
    :cond_31
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    throw p0
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_37} :catch_37

    :catch_37
    :goto_37
    return-void
.end method

.method private static final onBindViewHolder$lambda$1$lambda$0(Lcom/venter/filepicker/FileAdapter$ViewHolder;Landroid/graphics/Bitmap;)V
    .registers 3

    const-string v0, "$holder"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$image"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    invoke-virtual {p0}, Lcom/venter/filepicker/FileAdapter$ViewHolder;->getIconView()Landroid/widget/ImageView;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private static final onBindViewHolder$lambda$2(Lcom/venter/filepicker/FileAdapter;ILandroid/view/View;)V
    .registers 3

    const-string/jumbo p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 118
    iget-object p2, p0, Lcom/venter/filepicker/FileAdapter;->onItemClickListener:Lcom/venter/filepicker/OnItemClickListener;

    iget-object p0, p0, Lcom/venter/filepicker/FileAdapter;->fileModelsArray:[Lcom/venter/filepicker/FileModel;

    invoke-interface {p2, p0, p1}, Lcom/venter/filepicker/OnItemClickListener;->onClick([Lcom/venter/filepicker/FileModel;I)V

    return-void
.end method

.method private static final onBindViewHolder$lambda$3(Lcom/venter/filepicker/FileAdapter;ILandroid/view/View;)Z
    .registers 3

    const-string/jumbo p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 122
    iget-object p2, p0, Lcom/venter/filepicker/FileAdapter;->onItemLongClickListener:Lcom/venter/filepicker/OnItemLongClickListener;

    iget-object p0, p0, Lcom/venter/filepicker/FileAdapter;->fileModelsArray:[Lcom/venter/filepicker/FileModel;

    invoke-interface {p2, p0, p1}, Lcom/venter/filepicker/OnItemLongClickListener;->onLongClick([Lcom/venter/filepicker/FileModel;I)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public getItemCount()I
    .registers 2

    .line 127
    iget-object v0, p0, Lcom/venter/filepicker/FileAdapter;->fileModelsArray:[Lcom/venter/filepicker/FileModel;

    array-length v0, v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 3

    .line 23
    check-cast p1, Lcom/venter/filepicker/FileAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/venter/filepicker/FileAdapter;->onBindViewHolder(Lcom/venter/filepicker/FileAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/venter/filepicker/FileAdapter$ViewHolder;I)V
    .registers 7

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    invoke-virtual {p1}, Lcom/venter/filepicker/FileAdapter$ViewHolder;->getTextView()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/filepicker/FileAdapter;->fileModelsArray:[Lcom/venter/filepicker/FileModel;

    aget-object v1, v1, p2

    invoke-virtual {v1}, Lcom/venter/filepicker/FileModel;->getName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 81
    iget-object v0, p0, Lcom/venter/filepicker/FileAdapter;->fileModelsArray:[Lcom/venter/filepicker/FileModel;

    aget-object v0, v0, p2

    invoke-virtual {v0}, Lcom/venter/filepicker/FileModel;->getType()Lcom/venter/filepicker/FileType;

    move-result-object v0

    sget-object v1, Lcom/venter/filepicker/FileAdapter$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Lcom/venter/filepicker/FileType;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    const/high16 v3, -0x1000000

    if-eq v0, v1, :cond_81

    const/4 v1, 0x2

    if-eq v0, v1, :cond_61

    const/4 v1, 0x3

    if-eq v0, v1, :cond_34

    goto/16 :goto_a0

    .line 96
    :cond_34
    iget-object v0, p1, Lcom/venter/filepicker/FileAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 97
    sget v1, Lcom/venter/filepicker/R$drawable;->image:I

    .line 96
    invoke-static {v0, v1}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 98
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-boolean v1, p0, Lcom/venter/filepicker/FileAdapter;->isNightMode:Z

    if-eqz v1, :cond_48

    goto :goto_49

    :cond_48
    move v2, v3

    :goto_49
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 99
    invoke-virtual {p1}, Lcom/venter/filepicker/FileAdapter$ViewHolder;->getIconView()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 100
    new-instance v0, Ljava/lang/Thread;

    .line 113
    new-instance v1, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p2, p1}, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/venter/filepicker/FileAdapter;ILcom/venter/filepicker/FileAdapter$ViewHolder;)V

    .line 100
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 113
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_a0

    .line 90
    :cond_61
    iget-object v0, p1, Lcom/venter/filepicker/FileAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 91
    sget v1, Lcom/venter/filepicker/R$drawable;->folder:I

    .line 90
    invoke-static {v0, v1}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 92
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-boolean v1, p0, Lcom/venter/filepicker/FileAdapter;->isNightMode:Z

    if-eqz v1, :cond_75

    goto :goto_76

    :cond_75
    move v2, v3

    :goto_76
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 93
    invoke-virtual {p1}, Lcom/venter/filepicker/FileAdapter$ViewHolder;->getIconView()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_a0

    .line 84
    :cond_81
    iget-object v0, p1, Lcom/venter/filepicker/FileAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 85
    sget v1, Lcom/venter/filepicker/R$drawable;->file:I

    .line 84
    invoke-static {v0, v1}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 86
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-boolean v1, p0, Lcom/venter/filepicker/FileAdapter;->isNightMode:Z

    if-eqz v1, :cond_95

    goto :goto_96

    :cond_95
    move v2, v3

    :goto_96
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 87
    invoke-virtual {p1}, Lcom/venter/filepicker/FileAdapter$ViewHolder;->getIconView()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 117
    :goto_a0
    invoke-virtual {p1}, Lcom/venter/filepicker/FileAdapter$ViewHolder;->getContainerLayout()Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p2}, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda2;-><init>(Lcom/venter/filepicker/FileAdapter;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    invoke-virtual {p1}, Lcom/venter/filepicker/FileAdapter$ViewHolder;->getContainerLayout()Landroid/widget/LinearLayout;

    move-result-object p1

    new-instance v0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p2}, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda3;-><init>(Lcom/venter/filepicker/FileAdapter;I)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .registers 3

    .line 23
    invoke-virtual {p0, p1, p2}, Lcom/venter/filepicker/FileAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/venter/filepicker/FileAdapter$ViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/venter/filepicker/FileAdapter$ViewHolder;
    .registers 5

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/venter/filepicker/R$layout;->file_item:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 76
    new-instance p2, Lcom/venter/filepicker/FileAdapter$ViewHolder;

    const-string v0, "root"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/venter/filepicker/FileAdapter;->isStaggeredGrid:Z

    iget-boolean v1, p0, Lcom/venter/filepicker/FileAdapter;->isNightMode:Z

    invoke-direct {p2, p1, v0, v1}, Lcom/venter/filepicker/FileAdapter$ViewHolder;-><init>(Landroid/view/View;ZZ)V

    return-object p2
.end method

###### Class com.venter.filepicker.FileAdapter.ViewHolder (com.venter.filepicker.FileAdapter$ViewHolder)
.class public final Lcom/venter/filepicker/FileAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "FileAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/filepicker/FileAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0000\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0007J\u000e\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001dR\u001a\u0010\u0008\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u000b\"\u0004\u0008\u000c\u0010\rR\u001a\u0010\u000e\u001a\u00020\u000fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\"\u0004\u0008\u0012\u0010\u0013R\u001a\u0010\u0014\u001a\u00020\u0015X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\"\u0004\u0008\u0018\u0010\u0019\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/venter/filepicker/FileAdapter$ViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "parent",
        "Landroid/view/View;",
        "isStaggeredGrid",
        "",
        "isNightMode",
        "(Landroid/view/View;ZZ)V",
        "containerLayout",
        "Landroid/widget/LinearLayout;",
        "getContainerLayout",
        "()Landroid/widget/LinearLayout;",
        "setContainerLayout",
        "(Landroid/widget/LinearLayout;)V",
        "iconView",
        "Landroid/widget/ImageView;",
        "getIconView",
        "()Landroid/widget/ImageView;",
        "setIconView",
        "(Landroid/widget/ImageView;)V",
        "textView",
        "Landroid/widget/TextView;",
        "getTextView",
        "()Landroid/widget/TextView;",
        "setTextView",
        "(Landroid/widget/TextView;)V",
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

.field private iconView:Landroid/widget/ImageView;

.field private textView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;ZZ)V
    .registers 11

    const-string v0, "parent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 43
    sget v0, Lcom/venter/filepicker/R$id;->root:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "parent.findViewById(R.id.root)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/venter/filepicker/FileAdapter$ViewHolder;->containerLayout:Landroid/widget/LinearLayout;

    .line 44
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v0, 0x41a00000    # 20.0f

    .line 47
    invoke-virtual {p0, v0}, Lcom/venter/filepicker/FileAdapter$ViewHolder;->dp2px(F)I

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

    .line 49
    new-instance v0, Landroid/graphics/drawable/shapes/RoundRectShape;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroid/graphics/drawable/shapes/RoundRectShape;-><init>([FLandroid/graphics/RectF;[F)V

    .line 50
    new-instance v1, Landroid/graphics/drawable/ShapeDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/ShapeDrawable;-><init>()V

    .line 51
    check-cast v0, Landroid/graphics/drawable/shapes/Shape;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/ShapeDrawable;->setShape(Landroid/graphics/drawable/shapes/Shape;)V

    .line 52
    invoke-virtual {v1}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    const/4 v3, -0x1

    if-eqz p3, :cond_5b

    const-string v4, "#232323"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    goto :goto_5c

    :cond_5b
    move v4, v3

    :goto_5c
    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 53
    invoke-virtual {v1}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 55
    iget-object v0, p0, Lcom/venter/filepicker/FileAdapter$ViewHolder;->containerLayout:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/graphics/drawable/RippleDrawable;

    const/high16 v5, -0x1000000

    if-eqz p3, :cond_72

    move v6, v3

    goto :goto_73

    :cond_72
    move v6, v5

    .line 56
    :goto_73
    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    .line 57
    check-cast v1, Landroid/graphics/drawable/Drawable;

    .line 55
    invoke-direct {v4, v6, v1, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    check-cast v4, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 59
    sget v0, Lcom/venter/filepicker/R$id;->icon_view:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "parent.findViewById(R.id.icon_view)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/venter/filepicker/FileAdapter$ViewHolder;->iconView:Landroid/widget/ImageView;

    if-eqz p2, :cond_a6

    .line 63
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42a00000    # 80.0f

    invoke-virtual {p0, v1}, Lcom/venter/filepicker/FileAdapter$ViewHolder;->dp2px(F)I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/venter/filepicker/FileAdapter$ViewHolder;->dp2px(F)I

    move-result v1

    invoke-direct {p2, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast p2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    :cond_a6
    sget p2, Lcom/venter/filepicker/R$id;->text_view:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string p2, "parent.findViewById(R.id.text_view)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/venter/filepicker/FileAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    .line 67
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p2, v3, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast p2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    iget-object p1, p0, Lcom/venter/filepicker/FileAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    if-eqz p3, :cond_c5

    goto :goto_c6

    :cond_c5
    move v3, v5

    :goto_c6
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method public final dp2px(F)I
    .registers 3

    .line 38
    iget-object v0, p0, Lcom/venter/filepicker/FileAdapter$ViewHolder;->itemView:Landroid/view/View;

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

    .line 33
    iget-object v0, p0, Lcom/venter/filepicker/FileAdapter$ViewHolder;->containerLayout:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public final getIconView()Landroid/widget/ImageView;
    .registers 2

    .line 34
    iget-object v0, p0, Lcom/venter/filepicker/FileAdapter$ViewHolder;->iconView:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final getTextView()Landroid/widget/TextView;
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/venter/filepicker/FileAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    return-object v0
.end method

.method public final setContainerLayout(Landroid/widget/LinearLayout;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    iput-object p1, p0, Lcom/venter/filepicker/FileAdapter$ViewHolder;->containerLayout:Landroid/widget/LinearLayout;

    return-void
.end method

.method public final setIconView(Landroid/widget/ImageView;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    iput-object p1, p0, Lcom/venter/filepicker/FileAdapter$ViewHolder;->iconView:Landroid/widget/ImageView;

    return-void
.end method

.method public final setTextView(Landroid/widget/TextView;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    iput-object p1, p0, Lcom/venter/filepicker/FileAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    return-void
.end method

###### Class com.venter.filepicker.FileAdapter.WhenMappings (com.venter.filepicker.FileAdapter$WhenMappings)
.class public final synthetic Lcom/venter/filepicker/FileAdapter$WhenMappings;
.super Ljava/lang/Object;
.source "FileAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/filepicker/FileAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = "WhenMappings"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x8,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/venter/filepicker/FileType;->values()[Lcom/venter/filepicker/FileType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_7
    sget-object v1, Lcom/venter/filepicker/FileType;->FILE:Lcom/venter/filepicker/FileType;

    invoke-virtual {v1}, Lcom/venter/filepicker/FileType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_10} :catch_10

    :catch_10
    :try_start_10
    sget-object v1, Lcom/venter/filepicker/FileType;->FOLDER:Lcom/venter/filepicker/FileType;

    invoke-virtual {v1}, Lcom/venter/filepicker/FileType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_19} :catch_19

    :catch_19
    :try_start_19
    sget-object v1, Lcom/venter/filepicker/FileType;->IMAGE:Lcom/venter/filepicker/FileType;

    invoke-virtual {v1}, Lcom/venter/filepicker/FileType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_22
    .catch Ljava/lang/NoSuchFieldError; {:try_start_19 .. :try_end_22} :catch_22

    :catch_22
    sput-object v0, Lcom/venter/filepicker/FileAdapter$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method

###### Class com.venter.filepicker.FileAdapter$$ExternalSyntheticLambda0 (com.venter.filepicker.FileAdapter$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/FileAdapter$ViewHolder;

.field public final synthetic f$1:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/FileAdapter$ViewHolder;Landroid/graphics/Bitmap;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/venter/filepicker/FileAdapter$ViewHolder;

    iput-object p2, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda0;->f$1:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/venter/filepicker/FileAdapter$ViewHolder;

    iget-object v1, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda0;->f$1:Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lcom/venter/filepicker/FileAdapter;->$r8$lambda$0ckf4z5RlZqjE9F-C0p9a8rvWRs(Lcom/venter/filepicker/FileAdapter$ViewHolder;Landroid/graphics/Bitmap;)V

    return-void
.end method

###### Class com.venter.filepicker.FileAdapter$$ExternalSyntheticLambda1 (com.venter.filepicker.FileAdapter$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/FileAdapter;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/venter/filepicker/FileAdapter$ViewHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/FileAdapter;ILcom/venter/filepicker/FileAdapter$ViewHolder;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/venter/filepicker/FileAdapter;

    iput p2, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda1;->f$1:I

    iput-object p3, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda1;->f$2:Lcom/venter/filepicker/FileAdapter$ViewHolder;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/venter/filepicker/FileAdapter;

    iget v1, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda1;->f$1:I

    iget-object v2, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda1;->f$2:Lcom/venter/filepicker/FileAdapter$ViewHolder;

    invoke-static {v0, v1, v2}, Lcom/venter/filepicker/FileAdapter;->$r8$lambda$XgZ9W1zz57hObxJ35ulB5xCM-80(Lcom/venter/filepicker/FileAdapter;ILcom/venter/filepicker/FileAdapter$ViewHolder;)V

    return-void
.end method

###### Class com.venter.filepicker.FileAdapter$$ExternalSyntheticLambda2 (com.venter.filepicker.FileAdapter$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/FileAdapter;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/FileAdapter;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda2;->f$0:Lcom/venter/filepicker/FileAdapter;

    iput p2, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda2;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda2;->f$0:Lcom/venter/filepicker/FileAdapter;

    iget v1, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda2;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/venter/filepicker/FileAdapter;->$r8$lambda$uq_kRwz7Em3n__0IggQNgQTvpig(Lcom/venter/filepicker/FileAdapter;ILandroid/view/View;)V

    return-void
.end method

###### Class com.venter.filepicker.FileAdapter$$ExternalSyntheticLambda3 (com.venter.filepicker.FileAdapter$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/filepicker/FileAdapter;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/venter/filepicker/FileAdapter;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda3;->f$0:Lcom/venter/filepicker/FileAdapter;

    iput p2, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda3;->f$1:I

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 4

    iget-object v0, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda3;->f$0:Lcom/venter/filepicker/FileAdapter;

    iget v1, p0, Lcom/venter/filepicker/FileAdapter$$ExternalSyntheticLambda3;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/venter/filepicker/FileAdapter;->$r8$lambda$Jw49b4cjMqyUSOJ28i9DYvTULhg(Lcom/venter/filepicker/FileAdapter;ILandroid/view/View;)Z

    move-result p1

    return p1
.end method
