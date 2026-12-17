###### Class com.venter.hopweb.explorer.ExplorerAdapter (com.venter.hopweb.explorer.ExplorerAdapter)
.class public final Lcom/venter/hopweb/explorer/ExplorerAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "ExplorerAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;,
        Lcom/venter/hopweb/explorer/ExplorerAdapter$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0018B+\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006\u0012\u0006\u0010\u0008\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0002\u0010\u000cJ\u0008\u0010\u000e\u001a\u00020\u000fH\u0016J\u0018\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00022\u0006\u0010\u0013\u001a\u00020\u000fH\u0016J\u0018\u0010\u0014\u001a\u00020\u00022\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u000fH\u0016R\u0016\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\rR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/venter/hopweb/explorer/ExplorerAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;",
        "isNightMode",
        "",
        "fileModelsArray",
        "",
        "Lcom/venter/hopweb/explorer/ExplorerFileModel;",
        "onItemClickListener",
        "Lcom/venter/hopweb/explorer/OnItemClickListener;",
        "onItemLongClickListener",
        "Lcom/venter/hopweb/explorer/OnItemLongClickListener;",
        "(Z[Lcom/venter/hopweb/explorer/ExplorerFileModel;Lcom/venter/hopweb/explorer/OnItemClickListener;Lcom/venter/hopweb/explorer/OnItemLongClickListener;)V",
        "[Lcom/venter/hopweb/explorer/ExplorerFileModel;",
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
.field private final fileModelsArray:[Lcom/venter/hopweb/explorer/ExplorerFileModel;

.field private final isNightMode:Z

.field private final onItemClickListener:Lcom/venter/hopweb/explorer/OnItemClickListener;

.field private final onItemLongClickListener:Lcom/venter/hopweb/explorer/OnItemLongClickListener;


# direct methods
.method public static synthetic $r8$lambda$05l8qHU1IEw3YWal0iF0jAn4jI8(Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;Landroid/graphics/Bitmap;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter;->onBindViewHolder$lambda$3$lambda$2(Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public static synthetic $r8$lambda$3rsclPhSoNXEBPrFn14RGYLun1k(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/hopweb/explorer/ExplorerAdapter;->onBindViewHolder$lambda$4(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RDedvzE3luz4rtTJDef2y3dmXsg(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)Z
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/hopweb/explorer/ExplorerAdapter;->onBindViewHolder$lambda$1(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$aB1VjWYuQME4MYusmRQVVWu4V8k(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/hopweb/explorer/ExplorerAdapter;->onBindViewHolder$lambda$0(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$grveNSlWtOwESO5wN3xfxkQ0780(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/hopweb/explorer/ExplorerAdapter;->onBindViewHolder$lambda$3(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mvkH8Yp_4d9gu0RfPGNxuDs1eoI(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)Z
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/hopweb/explorer/ExplorerAdapter;->onBindViewHolder$lambda$5(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Z[Lcom/venter/hopweb/explorer/ExplorerFileModel;Lcom/venter/hopweb/explorer/OnItemClickListener;Lcom/venter/hopweb/explorer/OnItemLongClickListener;)V
    .registers 6

    const-string v0, "fileModelsArray"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemClickListener"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemLongClickListener"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 28
    iput-boolean p1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->isNightMode:Z

    .line 29
    iput-object p2, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->fileModelsArray:[Lcom/venter/hopweb/explorer/ExplorerFileModel;

    .line 30
    iput-object p3, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->onItemClickListener:Lcom/venter/hopweb/explorer/OnItemClickListener;

    .line 31
    iput-object p4, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->onItemLongClickListener:Lcom/venter/hopweb/explorer/OnItemLongClickListener;

    return-void
.end method

.method private static final onBindViewHolder$lambda$0(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)V
    .registers 3

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    iget-object p2, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->onItemClickListener:Lcom/venter/hopweb/explorer/OnItemClickListener;

    iget-object p0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->fileModelsArray:[Lcom/venter/hopweb/explorer/ExplorerFileModel;

    invoke-interface {p2, p0, p1}, Lcom/venter/hopweb/explorer/OnItemClickListener;->onClick([Lcom/venter/hopweb/explorer/ExplorerFileModel;I)V

    return-void
.end method

.method private static final onBindViewHolder$lambda$1(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)Z
    .registers 3

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    iget-object p2, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->onItemLongClickListener:Lcom/venter/hopweb/explorer/OnItemLongClickListener;

    iget-object p0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->fileModelsArray:[Lcom/venter/hopweb/explorer/ExplorerFileModel;

    invoke-interface {p2, p0, p1}, Lcom/venter/hopweb/explorer/OnItemLongClickListener;->onLongClick([Lcom/venter/hopweb/explorer/ExplorerFileModel;I)Z

    move-result p0

    return p0
.end method

.method private static final onBindViewHolder$lambda$3(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;)V
    .registers 4

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$holder"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    :try_start_a
    iget-object p0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->fileModelsArray:[Lcom/venter/hopweb/explorer/ExplorerFileModel;

    aget-object p0, p0, p1

    invoke-virtual {p0}, Lcom/venter/hopweb/explorer/ExplorerFileModel;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    const-string p1, "decodeFile(fileModelsArray[position].path)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result p1

    const/high16 v0, 0x6400000

    if-ge p1, v0, :cond_30

    .line 140
    invoke-virtual {p2}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->getIconView()Landroid/widget/ImageView;

    move-result-object p1

    new-instance v0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda5;

    invoke-direct {v0, p2, p0}, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda5;-><init>(Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    goto :goto_36

    .line 139
    :cond_30
    new-instance p0, Ljava/lang/Exception;

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    throw p0
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_36} :catch_36

    :catch_36
    :goto_36
    return-void
.end method

.method private static final onBindViewHolder$lambda$3$lambda$2(Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;Landroid/graphics/Bitmap;)V
    .registers 3

    const-string v0, "$holder"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$image"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 141
    invoke-virtual {p0}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->getIconView()Landroid/widget/ImageView;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private static final onBindViewHolder$lambda$4(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)V
    .registers 3

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 153
    iget-object p2, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->onItemClickListener:Lcom/venter/hopweb/explorer/OnItemClickListener;

    iget-object p0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->fileModelsArray:[Lcom/venter/hopweb/explorer/ExplorerFileModel;

    invoke-interface {p2, p0, p1}, Lcom/venter/hopweb/explorer/OnItemClickListener;->onClick([Lcom/venter/hopweb/explorer/ExplorerFileModel;I)V

    return-void
.end method

.method private static final onBindViewHolder$lambda$5(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)Z
    .registers 3

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 157
    iget-object p2, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->onItemLongClickListener:Lcom/venter/hopweb/explorer/OnItemLongClickListener;

    iget-object p0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->fileModelsArray:[Lcom/venter/hopweb/explorer/ExplorerFileModel;

    invoke-interface {p2, p0, p1}, Lcom/venter/hopweb/explorer/OnItemLongClickListener;->onLongClick([Lcom/venter/hopweb/explorer/ExplorerFileModel;I)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public getItemCount()I
    .registers 2

    .line 74
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->fileModelsArray:[Lcom/venter/hopweb/explorer/ExplorerFileModel;

    array-length v0, v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 3

    .line 27
    check-cast p1, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/venter/hopweb/explorer/ExplorerAdapter;->onBindViewHolder(Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;I)V
    .registers 8

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->fileModelsArray:[Lcom/venter/hopweb/explorer/ExplorerFileModel;

    aget-object v0, v0, p2

    invoke-virtual {v0}, Lcom/venter/hopweb/explorer/ExplorerFileModel;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".."

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, -0x1

    const/high16 v2, -0x1000000

    if-eqz v0, :cond_6e

    .line 80
    iget-object v0, p1, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v3, 0x7f070154

    invoke-static {v0, v3}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 82
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 83
    iget-boolean v3, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->isNightMode:Z

    if-eqz v3, :cond_30

    goto :goto_31

    :cond_30
    move v1, v2

    :goto_31
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 84
    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->getIconView()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 85
    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->getFileNameTextView()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->fileModelsArray:[Lcom/venter/hopweb/explorer/ExplorerFileModel;

    aget-object v1, v1, p2

    invoke-virtual {v1}, Lcom/venter/hopweb/explorer/ExplorerFileModel;->getName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->getFileDateTextView()Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 87
    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->getContainerLayout()Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2}, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/explorer/ExplorerAdapter;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 90
    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->getContainerLayout()Landroid/widget/LinearLayout;

    move-result-object p1

    new-instance v0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2}, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/explorer/ExplorerAdapter;I)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void

    .line 95
    :cond_6e
    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->getFileDateTextView()Landroid/widget/TextView;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 96
    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->getFileNameTextView()Landroid/widget/TextView;

    move-result-object v0

    iget-object v3, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->fileModelsArray:[Lcom/venter/hopweb/explorer/ExplorerFileModel;

    aget-object v3, v3, p2

    invoke-virtual {v3}, Lcom/venter/hopweb/explorer/ExplorerFileModel;->getName()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->getFileDateTextView()Landroid/widget/TextView;

    move-result-object v0

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->fileModelsArray:[Lcom/venter/hopweb/explorer/ExplorerFileModel;

    aget-object v4, v4, p2

    invoke-virtual {v4}, Lcom/venter/hopweb/explorer/ExplorerFileModel;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Lcom/venter/hopweb/u/Utils;->getFileLastTime(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->fileModelsArray:[Lcom/venter/hopweb/explorer/ExplorerFileModel;

    aget-object v0, v0, p2

    invoke-virtual {v0}, Lcom/venter/hopweb/explorer/ExplorerFileModel;->getType()Lcom/venter/hopweb/explorer/FileType;

    move-result-object v0

    sget-object v3, Lcom/venter/hopweb/explorer/ExplorerAdapter$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {v0}, Lcom/venter/hopweb/explorer/FileType;->ordinal()I

    move-result v0

    aget v0, v3, v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_110

    const/4 v3, 0x2

    if-eq v0, v3, :cond_eb

    const/4 v3, 0x3

    if-eq v0, v3, :cond_bc

    goto/16 :goto_1a0

    .line 131
    :cond_bc
    iget-object v0, p1, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v3, 0x7f0700d6

    invoke-static {v0, v3}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 133
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-boolean v3, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->isNightMode:Z

    if-eqz v3, :cond_d1

    goto :goto_d2

    :cond_d1
    move v1, v2

    :goto_d2
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 134
    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->getIconView()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 135
    new-instance v0, Ljava/lang/Thread;

    .line 148
    new-instance v1, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p2, p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda2;-><init>(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;)V

    .line 135
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 148
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto/16 :goto_1a0

    .line 124
    :cond_eb
    iget-object v0, p1, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v3, 0x7f0700b4

    invoke-static {v0, v3}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 126
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 127
    iget-boolean v3, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->isNightMode:Z

    if-eqz v3, :cond_103

    goto :goto_104

    :cond_103
    move v1, v2

    :goto_104
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 128
    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->getIconView()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_1a0

    .line 102
    :cond_110
    sget-object v0, Lcom/venter/hopweb/explorer/ExplorerFileModel;->Companion:Lcom/venter/hopweb/explorer/ExplorerFileModel$Companion;

    iget-object v3, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->fileModelsArray:[Lcom/venter/hopweb/explorer/ExplorerFileModel;

    aget-object v3, v3, p2

    invoke-virtual {v3}, Lcom/venter/hopweb/explorer/ExplorerFileModel;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/venter/hopweb/explorer/ExplorerFileModel$Companion;->getTextFileType(Ljava/lang/String;)Ltextwarrior/common/Language$Type;

    move-result-object v0

    sget-object v3, Lcom/venter/hopweb/explorer/ExplorerAdapter$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v0

    aget v0, v3, v0

    packed-switch v0, :pswitch_data_1ba

    .line 116
    iget-object v0, p1, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v3, 0x7f0700aa

    invoke-static {v0, v3}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_18a

    .line 114
    :pswitch_137
    iget-object v0, p1, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v3, 0x7f0700b1

    invoke-static {v0, v3}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_18a

    .line 112
    :pswitch_145
    iget-object v0, p1, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v3, 0x7f0700af

    invoke-static {v0, v3}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_18a

    .line 110
    :pswitch_153
    iget-object v0, p1, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v3, 0x7f0700b0

    invoke-static {v0, v3}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_18a

    .line 108
    :pswitch_161
    iget-object v0, p1, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v3, 0x7f0700ae

    invoke-static {v0, v3}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_18a

    .line 106
    :pswitch_16f
    iget-object v0, p1, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v3, 0x7f0700ab

    invoke-static {v0, v3}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_18a

    .line 104
    :pswitch_17d
    iget-object v0, p1, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v3, 0x7f0700ac

    invoke-static {v0, v3}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 119
    :goto_18a
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 120
    iget-boolean v3, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->isNightMode:Z

    if-eqz v3, :cond_195

    goto :goto_196

    :cond_195
    move v1, v2

    :goto_196
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 121
    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->getIconView()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 152
    :goto_1a0
    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->getContainerLayout()Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p2}, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda3;-><init>(Lcom/venter/hopweb/explorer/ExplorerAdapter;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->getContainerLayout()Landroid/widget/LinearLayout;

    move-result-object p1

    new-instance v0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p2}, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda4;-><init>(Lcom/venter/hopweb/explorer/ExplorerAdapter;I)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void

    nop

    :pswitch_data_1ba
    .packed-switch 0x1
        :pswitch_17d
        :pswitch_16f
        :pswitch_161
        :pswitch_153
        :pswitch_145
        :pswitch_137
    .end packed-switch
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .registers 3

    .line 27
    invoke-virtual {p0, p1, p2}, Lcom/venter/hopweb/explorer/ExplorerAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;
    .registers 5

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0b0039

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 70
    new-instance p2, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;

    const-string v0, "root"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter;->isNightMode:Z

    invoke-direct {p2, p1, v0}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;-><init>(Landroid/view/View;Z)V

    return-object p2
.end method

###### Class com.venter.hopweb.explorer.ExplorerAdapter.ViewHolder (com.venter.hopweb.explorer.ExplorerAdapter$ViewHolder)
.class public final Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "ExplorerAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/explorer/ExplorerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0000\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u000e\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u001fR\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\r\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001a\u0010\u0013\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0010\"\u0004\u0008\u0015\u0010\u0012R\u001a\u0010\u0016\u001a\u00020\u0017X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019\"\u0004\u0008\u001a\u0010\u001b\u00a8\u0006 "
    }
    d2 = {
        "Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;",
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
        "fileDateTextView",
        "Landroid/widget/TextView;",
        "getFileDateTextView",
        "()Landroid/widget/TextView;",
        "setFileDateTextView",
        "(Landroid/widget/TextView;)V",
        "fileNameTextView",
        "getFileNameTextView",
        "setFileNameTextView",
        "iconView",
        "Landroid/widget/ImageView;",
        "getIconView",
        "()Landroid/widget/ImageView;",
        "setIconView",
        "(Landroid/widget/ImageView;)V",
        "dp2px",
        "",
        "dpValue",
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


# instance fields
.field private containerLayout:Landroid/widget/LinearLayout;

.field private fileDateTextView:Landroid/widget/TextView;

.field private fileNameTextView:Landroid/widget/TextView;

.field private iconView:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/view/View;Z)V
    .registers 8

    const-string v0, "parent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const v0, 0x7f0801b9

    .line 46
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "parent.findViewById(R.id.root)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->containerLayout:Landroid/widget/LinearLayout;

    const/high16 v0, 0x41a00000    # 20.0f

    .line 48
    invoke-virtual {p0, v0}, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->dp2px(F)I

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

    .line 50
    new-instance v0, Landroid/graphics/drawable/shapes/RoundRectShape;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroid/graphics/drawable/shapes/RoundRectShape;-><init>([FLandroid/graphics/RectF;[F)V

    .line 51
    new-instance v1, Landroid/graphics/drawable/ShapeDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/ShapeDrawable;-><init>()V

    .line 52
    check-cast v0, Landroid/graphics/drawable/shapes/Shape;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/ShapeDrawable;->setShape(Landroid/graphics/drawable/shapes/Shape;)V

    .line 53
    invoke-virtual {v1}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f05001f

    invoke-static {v3, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 54
    invoke-virtual {v1}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 56
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->containerLayout:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/graphics/drawable/RippleDrawable;

    if-eqz p2, :cond_6e

    const/4 p2, -0x1

    goto :goto_70

    :cond_6e
    const/high16 p2, -0x1000000

    .line 57
    :goto_70
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p2

    .line 58
    check-cast v1, Landroid/graphics/drawable/Drawable;

    .line 56
    invoke-direct {v3, p2, v1, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    check-cast v3, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const p2, 0x7f080103

    .line 60
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const-string v0, "parent.findViewById(R.id.icon_view)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->iconView:Landroid/widget/ImageView;

    const p2, 0x7f0800d8

    .line 62
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const-string v0, "parent.findViewById(R.id.file_name_text_view)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->fileNameTextView:Landroid/widget/TextView;

    const p2, 0x7f0800d7

    .line 63
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string p2, "parent.findViewById(R.id.file_date_text_view)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->fileDateTextView:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final dp2px(F)I
    .registers 3

    .line 41
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->itemView:Landroid/view/View;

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

    .line 35
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->containerLayout:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public final getFileDateTextView()Landroid/widget/TextView;
    .registers 2

    .line 38
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->fileDateTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getFileNameTextView()Landroid/widget/TextView;
    .registers 2

    .line 37
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->fileNameTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getIconView()Landroid/widget/ImageView;
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->iconView:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final setContainerLayout(Landroid/widget/LinearLayout;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->containerLayout:Landroid/widget/LinearLayout;

    return-void
.end method

.method public final setFileDateTextView(Landroid/widget/TextView;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->fileDateTextView:Landroid/widget/TextView;

    return-void
.end method

.method public final setFileNameTextView(Landroid/widget/TextView;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->fileNameTextView:Landroid/widget/TextView;

    return-void
.end method

.method public final setIconView(Landroid/widget/ImageView;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;->iconView:Landroid/widget/ImageView;

    return-void
.end method

###### Class com.venter.hopweb.explorer.ExplorerAdapter.WhenMappings (com.venter.hopweb.explorer.ExplorerAdapter$WhenMappings)
.class public final synthetic Lcom/venter/hopweb/explorer/ExplorerAdapter$WhenMappings;
.super Ljava/lang/Object;
.source "ExplorerAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/explorer/ExplorerAdapter;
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

.field public static final synthetic $EnumSwitchMapping$1:[I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    invoke-static {}, Ltextwarrior/common/Language$Type;->values()[Ltextwarrior/common/Language$Type;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x1

    :try_start_8
    sget-object v2, Ltextwarrior/common/Language$Type;->HTML:Ltextwarrior/common/Language$Type;

    invoke-virtual {v2}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_10} :catch_10

    :catch_10
    const/4 v2, 0x2

    :try_start_11
    sget-object v3, Ltextwarrior/common/Language$Type;->CSS:Ltextwarrior/common/Language$Type;

    invoke-virtual {v3}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v3

    aput v2, v0, v3
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_11 .. :try_end_19} :catch_19

    :catch_19
    const/4 v3, 0x3

    :try_start_1a
    sget-object v4, Ltextwarrior/common/Language$Type;->JS:Ltextwarrior/common/Language$Type;

    invoke-virtual {v4}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v4

    aput v3, v0, v4
    :try_end_22
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1a .. :try_end_22} :catch_22

    :catch_22
    :try_start_22
    sget-object v4, Ltextwarrior/common/Language$Type;->PHP:Ltextwarrior/common/Language$Type;

    invoke-virtual {v4}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v4

    const/4 v5, 0x4

    aput v5, v0, v4
    :try_end_2b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_22 .. :try_end_2b} :catch_2b

    :catch_2b
    :try_start_2b
    sget-object v4, Ltextwarrior/common/Language$Type;->JSON:Ltextwarrior/common/Language$Type;

    invoke-virtual {v4}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v4

    const/4 v5, 0x5

    aput v5, v0, v4
    :try_end_34
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2b .. :try_end_34} :catch_34

    :catch_34
    :try_start_34
    sget-object v4, Ltextwarrior/common/Language$Type;->XML:Ltextwarrior/common/Language$Type;

    invoke-virtual {v4}, Ltextwarrior/common/Language$Type;->ordinal()I

    move-result v4

    const/4 v5, 0x6

    aput v5, v0, v4
    :try_end_3d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_34 .. :try_end_3d} :catch_3d

    :catch_3d
    sput-object v0, Lcom/venter/hopweb/explorer/ExplorerAdapter$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-static {}, Lcom/venter/hopweb/explorer/FileType;->values()[Lcom/venter/hopweb/explorer/FileType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_46
    sget-object v4, Lcom/venter/hopweb/explorer/FileType;->TEXT:Lcom/venter/hopweb/explorer/FileType;

    invoke-virtual {v4}, Lcom/venter/hopweb/explorer/FileType;->ordinal()I

    move-result v4

    aput v1, v0, v4
    :try_end_4e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_46 .. :try_end_4e} :catch_4e

    :catch_4e
    :try_start_4e
    sget-object v1, Lcom/venter/hopweb/explorer/FileType;->FOLDER:Lcom/venter/hopweb/explorer/FileType;

    invoke-virtual {v1}, Lcom/venter/hopweb/explorer/FileType;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_56
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4e .. :try_end_56} :catch_56

    :catch_56
    :try_start_56
    sget-object v1, Lcom/venter/hopweb/explorer/FileType;->IMAGE:Lcom/venter/hopweb/explorer/FileType;

    invoke-virtual {v1}, Lcom/venter/hopweb/explorer/FileType;->ordinal()I

    move-result v1

    aput v3, v0, v1
    :try_end_5e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_56 .. :try_end_5e} :catch_5e

    :catch_5e
    sput-object v0, Lcom/venter/hopweb/explorer/ExplorerAdapter$WhenMappings;->$EnumSwitchMapping$1:[I

    return-void
.end method

###### Class com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda0 (com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/explorer/ExplorerAdapter;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter;

    iput p2, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter;

    iget v1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter;->$r8$lambda$aB1VjWYuQME4MYusmRQVVWu4V8k(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda1 (com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/explorer/ExplorerAdapter;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter;

    iput p2, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda1;->f$1:I

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter;

    iget v1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda1;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter;->$r8$lambda$RDedvzE3luz4rtTJDef2y3dmXsg(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)Z

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda2 (com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter;

    iput p2, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda2;->f$1:I

    iput-object p3, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda2;->f$2:Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter;

    iget v1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda2;->f$1:I

    iget-object v2, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda2;->f$2:Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;

    invoke-static {v0, v1, v2}, Lcom/venter/hopweb/explorer/ExplorerAdapter;->$r8$lambda$grveNSlWtOwESO5wN3xfxkQ0780(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;)V

    return-void
.end method

###### Class com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda3 (com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/explorer/ExplorerAdapter;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter;

    iput p2, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda3;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter;

    iget v1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda3;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter;->$r8$lambda$3rsclPhSoNXEBPrFn14RGYLun1k(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda4 (com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/explorer/ExplorerAdapter;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter;

    iput p2, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda4;->f$1:I

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter;

    iget v1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda4;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/explorer/ExplorerAdapter;->$r8$lambda$mvkH8Yp_4d9gu0RfPGNxuDs1eoI(Lcom/venter/hopweb/explorer/ExplorerAdapter;ILandroid/view/View;)Z

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda5 (com.venter.hopweb.explorer.ExplorerAdapter$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;

.field public final synthetic f$1:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;Landroid/graphics/Bitmap;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda5;->f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;

    iput-object p2, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda5;->f$1:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda5;->f$0:Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;

    iget-object v1, p0, Lcom/venter/hopweb/explorer/ExplorerAdapter$$ExternalSyntheticLambda5;->f$1:Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lcom/venter/hopweb/explorer/ExplorerAdapter;->$r8$lambda$05l8qHU1IEw3YWal0iF0jAn4jI8(Lcom/venter/hopweb/explorer/ExplorerAdapter$ViewHolder;Landroid/graphics/Bitmap;)V

    return-void
.end method
