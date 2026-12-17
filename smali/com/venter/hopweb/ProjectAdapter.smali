###### Class com.venter.hopweb.ProjectAdapter (com.venter.hopweb.ProjectAdapter)
.class public final Lcom/venter/hopweb/ProjectAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "ProjectAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/ProjectAdapter$DataBean;,
        Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;,
        Lcom/venter/hopweb/ProjectAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/venter/hopweb/ProjectAdapter$ViewHolder;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0003\u001b\u001c\u001dB-\u0012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\n\u00a2\u0006\u0002\u0010\u000bJ\u0008\u0010\u0012\u001a\u00020\nH\u0016J\u0018\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u00022\u0006\u0010\u0016\u001a\u00020\nH\u0016J\u0018\u0010\u0017\u001a\u00020\u00022\u0006\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\nH\u0016R\u0019\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004\u00a2\u0006\n\n\u0002\u0010\u000e\u001a\u0004\u0008\u000c\u0010\rR\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/venter/hopweb/ProjectAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/venter/hopweb/ProjectAdapter$ViewHolder;",
        "dataBeanArray",
        "",
        "Lcom/venter/hopweb/ProjectAdapter$DataBean;",
        "onItemClickListener",
        "Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;",
        "onItemLongClickListener",
        "itemLayout",
        "",
        "([Lcom/venter/hopweb/ProjectAdapter$DataBean;Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;I)V",
        "getDataBeanArray",
        "()[Lcom/venter/hopweb/ProjectAdapter$DataBean;",
        "[Lcom/venter/hopweb/ProjectAdapter$DataBean;",
        "getOnItemClickListener",
        "()Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;",
        "getOnItemLongClickListener",
        "getItemCount",
        "onBindViewHolder",
        "",
        "holder",
        "position",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "DataBean",
        "OnItemClickListener",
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
.field private final dataBeanArray:[Lcom/venter/hopweb/ProjectAdapter$DataBean;

.field private final itemLayout:I

.field private final onItemClickListener:Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;

.field private final onItemLongClickListener:Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;


# direct methods
.method public static synthetic $r8$lambda$GUs0Ko-awfUYVos0ebtzob5nFoo(Lcom/venter/hopweb/ProjectAdapter;ILandroid/view/View;)Z
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/hopweb/ProjectAdapter;->onBindViewHolder$lambda$1(Lcom/venter/hopweb/ProjectAdapter;ILandroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$nhpKHXjE2aXZANone-3hoE3GGig(Lcom/venter/hopweb/ProjectAdapter;ILandroid/view/View;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/hopweb/ProjectAdapter;->onBindViewHolder$lambda$0(Lcom/venter/hopweb/ProjectAdapter;ILandroid/view/View;)V

    return-void
.end method

.method public constructor <init>([Lcom/venter/hopweb/ProjectAdapter$DataBean;Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;I)V
    .registers 6

    const-string v0, "dataBeanArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemClickListener"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemLongClickListener"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/venter/hopweb/ProjectAdapter;->dataBeanArray:[Lcom/venter/hopweb/ProjectAdapter$DataBean;

    iput-object p2, p0, Lcom/venter/hopweb/ProjectAdapter;->onItemClickListener:Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;

    .line 17
    iput-object p3, p0, Lcom/venter/hopweb/ProjectAdapter;->onItemLongClickListener:Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;

    iput p4, p0, Lcom/venter/hopweb/ProjectAdapter;->itemLayout:I

    return-void
.end method

.method public synthetic constructor <init>([Lcom/venter/hopweb/ProjectAdapter$DataBean;Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 7

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_7

    const p4, 0x7f0b0084

    .line 16
    :cond_7
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/venter/hopweb/ProjectAdapter;-><init>([Lcom/venter/hopweb/ProjectAdapter$DataBean;Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;I)V

    return-void
.end method

.method private static final onBindViewHolder$lambda$0(Lcom/venter/hopweb/ProjectAdapter;ILandroid/view/View;)V
    .registers 3

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 52
    iget-object p2, p0, Lcom/venter/hopweb/ProjectAdapter;->onItemClickListener:Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;

    iget-object p0, p0, Lcom/venter/hopweb/ProjectAdapter;->dataBeanArray:[Lcom/venter/hopweb/ProjectAdapter$DataBean;

    aget-object p0, p0, p1

    invoke-virtual {p0}, Lcom/venter/hopweb/ProjectAdapter$DataBean;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-interface {p2, p0}, Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;->onClick(Ljava/io/File;)V

    return-void
.end method

.method private static final onBindViewHolder$lambda$1(Lcom/venter/hopweb/ProjectAdapter;ILandroid/view/View;)Z
    .registers 3

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    iget-object p2, p0, Lcom/venter/hopweb/ProjectAdapter;->onItemLongClickListener:Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;

    iget-object p0, p0, Lcom/venter/hopweb/ProjectAdapter;->dataBeanArray:[Lcom/venter/hopweb/ProjectAdapter$DataBean;

    aget-object p0, p0, p1

    invoke-virtual {p0}, Lcom/venter/hopweb/ProjectAdapter$DataBean;->getFile()Ljava/io/File;

    move-result-object p0

    invoke-interface {p2, p0}, Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;->onClick(Ljava/io/File;)V

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final getDataBeanArray()[Lcom/venter/hopweb/ProjectAdapter$DataBean;
    .registers 2

    .line 16
    iget-object v0, p0, Lcom/venter/hopweb/ProjectAdapter;->dataBeanArray:[Lcom/venter/hopweb/ProjectAdapter$DataBean;

    return-object v0
.end method

.method public getItemCount()I
    .registers 2

    .line 62
    iget-object v0, p0, Lcom/venter/hopweb/ProjectAdapter;->dataBeanArray:[Lcom/venter/hopweb/ProjectAdapter$DataBean;

    array-length v0, v0

    return v0
.end method

.method public final getOnItemClickListener()Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;
    .registers 2

    .line 16
    iget-object v0, p0, Lcom/venter/hopweb/ProjectAdapter;->onItemClickListener:Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;

    return-object v0
.end method

.method public final getOnItemLongClickListener()Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;
    .registers 2

    .line 17
    iget-object v0, p0, Lcom/venter/hopweb/ProjectAdapter;->onItemLongClickListener:Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;

    return-object v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 3

    .line 16
    check-cast p1, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/venter/hopweb/ProjectAdapter;->onBindViewHolder(Lcom/venter/hopweb/ProjectAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/venter/hopweb/ProjectAdapter$ViewHolder;I)V
    .registers 5

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    invoke-virtual {p1}, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->getIconImageView()Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/hopweb/ProjectAdapter;->dataBeanArray:[Lcom/venter/hopweb/ProjectAdapter$DataBean;

    aget-object v1, v1, p2

    invoke-virtual {v1}, Lcom/venter/hopweb/ProjectAdapter$DataBean;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 48
    invoke-virtual {p1}, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->getTitleTextView()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/hopweb/ProjectAdapter;->dataBeanArray:[Lcom/venter/hopweb/ProjectAdapter$DataBean;

    aget-object v1, v1, p2

    invoke-virtual {v1}, Lcom/venter/hopweb/ProjectAdapter$DataBean;->getTitle()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 49
    invoke-virtual {p1}, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->getTimeTextView()Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/hopweb/ProjectAdapter;->dataBeanArray:[Lcom/venter/hopweb/ProjectAdapter$DataBean;

    aget-object v1, v1, p2

    invoke-virtual {v1}, Lcom/venter/hopweb/ProjectAdapter$DataBean;->getTime()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    invoke-virtual {p1}, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->getRootLinearLayout()Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Lcom/venter/hopweb/ProjectAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2}, Lcom/venter/hopweb/ProjectAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/ProjectAdapter;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 55
    invoke-virtual {p1}, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->getRootLinearLayout()Landroid/widget/LinearLayout;

    move-result-object p1

    new-instance v0, Lcom/venter/hopweb/ProjectAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2}, Lcom/venter/hopweb/ProjectAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/ProjectAdapter;I)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .registers 3

    .line 16
    invoke-virtual {p0, p1, p2}, Lcom/venter/hopweb/ProjectAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/venter/hopweb/ProjectAdapter$ViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/venter/hopweb/ProjectAdapter$ViewHolder;
    .registers 5

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iget v0, p0, Lcom/venter/hopweb/ProjectAdapter;->itemLayout:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 43
    new-instance p2, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;

    const-string v0, "root"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, p1}, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method

###### Class com.venter.hopweb.ProjectAdapter.DataBean (com.venter.hopweb.ProjectAdapter$DataBean)
.class public final Lcom/venter/hopweb/ProjectAdapter$DataBean;
.super Ljava/lang/Object;
.source "ProjectAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/ProjectAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DataBean"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\tR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000f\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/venter/hopweb/ProjectAdapter$DataBean;",
        "",
        "icon",
        "Landroid/graphics/Bitmap;",
        "title",
        "",
        "time",
        "file",
        "Ljava/io/File;",
        "(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V",
        "getFile",
        "()Ljava/io/File;",
        "getIcon",
        "()Landroid/graphics/Bitmap;",
        "getTime",
        "()Ljava/lang/String;",
        "getTitle",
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
.field private final file:Ljava/io/File;

.field private final icon:Landroid/graphics/Bitmap;

.field private final time:Ljava/lang/String;

.field private final title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    .registers 6

    const-string v0, "icon"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "title"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "time"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ProjectAdapter$DataBean;->icon:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/venter/hopweb/ProjectAdapter$DataBean;->title:Ljava/lang/String;

    iput-object p3, p0, Lcom/venter/hopweb/ProjectAdapter$DataBean;->time:Ljava/lang/String;

    iput-object p4, p0, Lcom/venter/hopweb/ProjectAdapter$DataBean;->file:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final getFile()Ljava/io/File;
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/venter/hopweb/ProjectAdapter$DataBean;->file:Ljava/io/File;

    return-object v0
.end method

.method public final getIcon()Landroid/graphics/Bitmap;
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/venter/hopweb/ProjectAdapter$DataBean;->icon:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getTime()Ljava/lang/String;
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/venter/hopweb/ProjectAdapter$DataBean;->time:Ljava/lang/String;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/venter/hopweb/ProjectAdapter$DataBean;->title:Ljava/lang/String;

    return-object v0
.end method

###### Class com.venter.hopweb.ProjectAdapter.OnItemClickListener (com.venter.hopweb.ProjectAdapter$OnItemClickListener)
.class public interface abstract Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;
.super Ljava/lang/Object;
.source "ProjectAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/ProjectAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnItemClickListener"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008f\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&\u00a8\u0006\u0006"
    }
    d2 = {
        "Lcom/venter/hopweb/ProjectAdapter$OnItemClickListener;",
        "",
        "onClick",
        "",
        "file",
        "Ljava/io/File;",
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
.method public abstract onClick(Ljava/io/File;)V
.end method

###### Class com.venter.hopweb.ProjectAdapter.ViewHolder (com.venter.hopweb.ProjectAdapter$ViewHolder)
.class public final Lcom/venter/hopweb/ProjectAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "ProjectAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/ProjectAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004R\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u001a\u0010\u000b\u001a\u00020\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010R\u001a\u0010\u0011\u001a\u00020\u0012X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\"\u0004\u0008\u0015\u0010\u0016R\u001a\u0010\u0017\u001a\u00020\u0012X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0018\u0010\u0014\"\u0004\u0008\u0019\u0010\u0016\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/venter/hopweb/ProjectAdapter$ViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "itemView",
        "Landroid/view/View;",
        "(Landroid/view/View;)V",
        "iconImageView",
        "Landroid/widget/ImageView;",
        "getIconImageView",
        "()Landroid/widget/ImageView;",
        "setIconImageView",
        "(Landroid/widget/ImageView;)V",
        "rootLinearLayout",
        "Landroid/widget/LinearLayout;",
        "getRootLinearLayout",
        "()Landroid/widget/LinearLayout;",
        "setRootLinearLayout",
        "(Landroid/widget/LinearLayout;)V",
        "timeTextView",
        "Landroid/widget/TextView;",
        "getTimeTextView",
        "()Landroid/widget/TextView;",
        "setTimeTextView",
        "(Landroid/widget/TextView;)V",
        "titleTextView",
        "getTitleTextView",
        "setTitleTextView",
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
.field private iconImageView:Landroid/widget/ImageView;

.field private rootLinearLayout:Landroid/widget/LinearLayout;

.field private timeTextView:Landroid/widget/TextView;

.field private titleTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 4

    const-string v0, "itemView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const v0, 0x7f080103

    .line 27
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "itemView.findViewById(R.id.icon_view)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->iconImageView:Landroid/widget/ImageView;

    const v0, 0x7f080239

    .line 28
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "itemView.findViewById(R.id.title_text_view)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->titleTextView:Landroid/widget/TextView;

    const v0, 0x7f080233

    .line 29
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "itemView.findViewById(R.id.time_text_view)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->timeTextView:Landroid/widget/TextView;

    const v0, 0x7f0801bb

    .line 30
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "itemView.findViewById(R.id.root_linear_layout)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->rootLinearLayout:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final getIconImageView()Landroid/widget/ImageView;
    .registers 2

    .line 23
    iget-object v0, p0, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->iconImageView:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final getRootLinearLayout()Landroid/widget/LinearLayout;
    .registers 2

    .line 22
    iget-object v0, p0, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->rootLinearLayout:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method public final getTimeTextView()Landroid/widget/TextView;
    .registers 2

    .line 25
    iget-object v0, p0, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->timeTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getTitleTextView()Landroid/widget/TextView;
    .registers 2

    .line 24
    iget-object v0, p0, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->titleTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method public final setIconImageView(Landroid/widget/ImageView;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    iput-object p1, p0, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->iconImageView:Landroid/widget/ImageView;

    return-void
.end method

.method public final setRootLinearLayout(Landroid/widget/LinearLayout;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    iput-object p1, p0, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->rootLinearLayout:Landroid/widget/LinearLayout;

    return-void
.end method

.method public final setTimeTextView(Landroid/widget/TextView;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    iput-object p1, p0, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->timeTextView:Landroid/widget/TextView;

    return-void
.end method

.method public final setTitleTextView(Landroid/widget/TextView;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    iput-object p1, p0, Lcom/venter/hopweb/ProjectAdapter$ViewHolder;->titleTextView:Landroid/widget/TextView;

    return-void
.end method

###### Class com.venter.hopweb.ProjectAdapter$$ExternalSyntheticLambda0 (com.venter.hopweb.ProjectAdapter$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/ProjectAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/ProjectAdapter;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/ProjectAdapter;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ProjectAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ProjectAdapter;

    iput p2, p0, Lcom/venter/hopweb/ProjectAdapter$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/ProjectAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ProjectAdapter;

    iget v1, p0, Lcom/venter/hopweb/ProjectAdapter$$ExternalSyntheticLambda0;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/ProjectAdapter;->$r8$lambda$nhpKHXjE2aXZANone-3hoE3GGig(Lcom/venter/hopweb/ProjectAdapter;ILandroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.ProjectAdapter$$ExternalSyntheticLambda1 (com.venter.hopweb.ProjectAdapter$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/ProjectAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/ProjectAdapter;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/ProjectAdapter;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ProjectAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/ProjectAdapter;

    iput p2, p0, Lcom/venter/hopweb/ProjectAdapter$$ExternalSyntheticLambda1;->f$1:I

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/ProjectAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/ProjectAdapter;

    iget v1, p0, Lcom/venter/hopweb/ProjectAdapter$$ExternalSyntheticLambda1;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/ProjectAdapter;->$r8$lambda$GUs0Ko-awfUYVos0ebtzob5nFoo(Lcom/venter/hopweb/ProjectAdapter;ILandroid/view/View;)Z

    move-result p1

    return p1
.end method
