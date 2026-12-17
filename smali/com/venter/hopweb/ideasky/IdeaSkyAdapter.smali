###### Class com.venter.hopweb.ideasky.IdeaSkyAdapter (com.venter.hopweb.ideasky.IdeaSkyAdapter)
.class public final Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "IdeaSkyAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u001cB-\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0006\u0010\t\u001a\u00020\u0008\u0012\u0006\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0002\u0010\u000cJ\u0008\u0010\u0013\u001a\u00020\u0008H\u0016J\u0018\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00022\u0006\u0010\u0017\u001a\u00020\u0008H\u0016J\u0018\u0010\u0018\u001a\u00020\u00022\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u0008H\u0016R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\t\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\n\u001a\u00020\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u0011R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0010\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;",
        "activity",
        "Landroid/app/Activity;",
        "ridJsonArray",
        "Lcom/google/gson/JsonArray;",
        "width",
        "",
        "height",
        "isGlobal",
        "",
        "(Landroid/app/Activity;Lcom/google/gson/JsonArray;IIZ)V",
        "getActivity",
        "()Landroid/app/Activity;",
        "getHeight",
        "()I",
        "()Z",
        "getWidth",
        "getItemCount",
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
.field private final activity:Landroid/app/Activity;

.field private final height:I

.field private final isGlobal:Z

.field private final ridJsonArray:Lcom/google/gson/JsonArray;

.field private final width:I


# direct methods
.method public static synthetic $r8$lambda$BKFDdrKvIKA4MRJWuXKZ2QQAGiQ(Lcom/venter/hopweb/ideasky/IdeaCard;ILcom/venter/hopweb/ideasky/IdeaSkyAdapter;Lcom/venter/hopweb/ideasky/ShortInfModel;Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->onBindViewHolder$lambda$2$lambda$1(Lcom/venter/hopweb/ideasky/IdeaCard;ILcom/venter/hopweb/ideasky/IdeaSkyAdapter;Lcom/venter/hopweb/ideasky/ShortInfModel;Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sVDEriGdqx1RhY2g6QGHAnZYLUw(ILcom/venter/hopweb/ideasky/IdeaSkyAdapter;Lcom/venter/hopweb/ideasky/IdeaCard;Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->onBindViewHolder$lambda$2(ILcom/venter/hopweb/ideasky/IdeaSkyAdapter;Lcom/venter/hopweb/ideasky/IdeaCard;Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zFafXxLW8xEWC-ZBQhf5bptcG1c(Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;ILandroid/view/View;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->onBindViewHolder$lambda$2$lambda$1$lambda$0(Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;ILandroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/google/gson/JsonArray;IIZ)V
    .registers 7

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ridJsonArray"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 15
    iput-object p1, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->ridJsonArray:Lcom/google/gson/JsonArray;

    iput p3, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->width:I

    .line 16
    iput p4, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->height:I

    iput-boolean p5, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->isGlobal:Z

    return-void
.end method

.method private static final onBindViewHolder$lambda$2(ILcom/venter/hopweb/ideasky/IdeaSkyAdapter;Lcom/venter/hopweb/ideasky/IdeaCard;Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;)V
    .registers 12

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$ideaCard"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$holder"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    :try_start_f
    sget-object v0, Lcom/venter/hopweb/ideasky/ServerHelper;->Companion:Lcom/venter/hopweb/ideasky/ServerHelper$Companion;

    invoke-virtual {v0, p0}, Lcom/venter/hopweb/ideasky/ServerHelper$Companion;->getItemShortInf(I)Lcom/venter/hopweb/ideasky/ShortInfModel;

    move-result-object v5

    .line 47
    iget-object v0, p1, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->activity:Landroid/app/Activity;

    new-instance v7, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda0;

    move-object v1, v7

    move-object v2, p2

    move v3, p0

    move-object v4, p1

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/ideasky/IdeaCard;ILcom/venter/hopweb/ideasky/IdeaSkyAdapter;Lcom/venter/hopweb/ideasky/ShortInfModel;Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;)V

    invoke-virtual {v0, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_24} :catch_24

    :catch_24
    return-void
.end method

.method private static final onBindViewHolder$lambda$2$lambda$1(Lcom/venter/hopweb/ideasky/IdeaCard;ILcom/venter/hopweb/ideasky/IdeaSkyAdapter;Lcom/venter/hopweb/ideasky/ShortInfModel;Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;)V
    .registers 6

    const-string v0, "$ideaCard"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$shortInfModel"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$holder"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    sget-object v0, Lcom/venter/hopweb/ideasky/ServerHelper;->Companion:Lcom/venter/hopweb/ideasky/ServerHelper$Companion;

    iget-boolean p2, p2, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->isGlobal:Z

    invoke-virtual {v0, p1, p2}, Lcom/venter/hopweb/ideasky/ServerHelper$Companion;->getPosterUrl(IZ)Ljava/lang/String;

    move-result-object p2

    .line 49
    invoke-virtual {p3}, Lcom/venter/hopweb/ideasky/ShortInfModel;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3}, Lcom/venter/hopweb/ideasky/ShortInfModel;->getDescription()Ljava/lang/String;

    move-result-object p3

    .line 48
    invoke-virtual {p0, p2, v0, p3, p1}, Lcom/venter/hopweb/ideasky/IdeaCard;->init(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 50
    new-instance p2, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda1;

    invoke-direct {p2, p4, p1}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;I)V

    invoke-virtual {p0, p2}, Lcom/venter/hopweb/ideasky/IdeaCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static final onBindViewHolder$lambda$2$lambda$1$lambda$0(Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;ILandroid/view/View;)V
    .registers 5

    const-string p2, "$holder"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    new-instance p2, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/venter/hopweb/IdeaSkyDetailActivity;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "rid"

    .line 52
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 53
    invoke-virtual {p0}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public final getActivity()Landroid/app/Activity;
    .registers 2

    .line 15
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method public final getHeight()I
    .registers 2

    .line 16
    iget v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->height:I

    return v0
.end method

.method public getItemCount()I
    .registers 2

    .line 64
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->ridJsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v0}, Lcom/google/gson/JsonArray;->size()I

    move-result v0

    return v0
.end method

.method public final getWidth()I
    .registers 2

    .line 15
    iget v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->width:I

    return v0
.end method

.method public final isGlobal()Z
    .registers 2

    .line 16
    iget-boolean v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->isGlobal:Z

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .registers 3

    .line 15
    check-cast p1, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->onBindViewHolder(Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;I)V
    .registers 6

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    new-instance v0, Lcom/venter/hopweb/ideasky/IdeaCard;

    invoke-virtual {p1}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/venter/hopweb/ideasky/IdeaCard;-><init>(Landroid/content/Context;)V

    .line 35
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/ideasky/IdeaCard;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 38
    invoke-virtual {p1}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;->getView()Landroid/view/View;

    move-result-object v1

    const v2, 0x7f080085

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 39
    invoke-virtual {p1}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    move-object v2, v0

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 41
    iget-object v1, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->ridJsonArray:Lcom/google/gson/JsonArray;

    invoke-virtual {v1, p2}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object p2

    invoke-virtual {p2}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result p2

    .line 42
    new-instance v1, Ljava/lang/Thread;

    .line 60
    new-instance v2, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda2;

    invoke-direct {v2, p2, p0, v0, p1}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda2;-><init>(ILcom/venter/hopweb/ideasky/IdeaSkyAdapter;Lcom/venter/hopweb/ideasky/IdeaCard;Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;)V

    .line 42
    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 60
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .registers 3

    .line 15
    invoke-virtual {p0, p1, p2}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;
    .registers 7

    const-string p2, "parent"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    new-instance p2, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "parent.context"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0b003e

    const/4 v3, 0x0

    .line 30
    invoke-virtual {v1, v2, p1, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string v1, "from(parent.context)\n   \u2026ea_sky_item,parent,false)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget v1, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->width:I

    iget v2, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->height:I

    .line 29
    invoke-direct {p2, v0, p1, v1, v2}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;-><init>(Landroid/content/Context;Landroid/view/View;II)V

    return-object p2
.end method

###### Class com.venter.hopweb.ideasky.IdeaSkyAdapter.ViewHolder (com.venter.hopweb.ideasky.IdeaSkyAdapter$ViewHolder)
.class public final Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "IdeaSkyAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ViewHolder"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\n\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\tR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\r\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        "context",
        "Landroid/content/Context;",
        "view",
        "Landroid/view/View;",
        "width",
        "",
        "height",
        "(Landroid/content/Context;Landroid/view/View;II)V",
        "getContext",
        "()Landroid/content/Context;",
        "getHeight",
        "()I",
        "getView",
        "()Landroid/view/View;",
        "getWidth",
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
.field private final context:Landroid/content/Context;

.field private final height:I

.field private final view:Landroid/view/View;

.field private final width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;II)V
    .registers 6

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "view"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 19
    iput-object p1, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;->view:Landroid/view/View;

    iput p3, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;->width:I

    .line 20
    iput p4, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;->height:I

    const p1, 0x7f080085

    .line 23
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 24
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast p2, Landroid/view/ViewGroup$LayoutParams;

    .line 23
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .registers 2

    .line 19
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;->context:Landroid/content/Context;

    return-object v0
.end method

.method public final getHeight()I
    .registers 2

    .line 20
    iget v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;->height:I

    return v0
.end method

.method public final getView()Landroid/view/View;
    .registers 2

    .line 19
    iget-object v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;->view:Landroid/view/View;

    return-object v0
.end method

.method public final getWidth()I
    .registers 2

    .line 19
    iget v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;->width:I

    return v0
.end method

###### Class com.venter.hopweb.ideasky.IdeaSkyAdapter$$ExternalSyntheticLambda0 (com.venter.hopweb.ideasky.IdeaSkyAdapter$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/ideasky/IdeaCard;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;

.field public final synthetic f$3:Lcom/venter/hopweb/ideasky/ShortInfModel;

.field public final synthetic f$4:Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/ideasky/IdeaCard;ILcom/venter/hopweb/ideasky/IdeaSkyAdapter;Lcom/venter/hopweb/ideasky/ShortInfModel;Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ideasky/IdeaCard;

    iput p2, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda0;->f$2:Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;

    iput-object p4, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda0;->f$3:Lcom/venter/hopweb/ideasky/ShortInfModel;

    iput-object p5, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda0;->f$4:Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/ideasky/IdeaCard;

    iget v1, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda0;->f$2:Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;

    iget-object v3, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda0;->f$3:Lcom/venter/hopweb/ideasky/ShortInfModel;

    iget-object v4, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda0;->f$4:Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->$r8$lambda$BKFDdrKvIKA4MRJWuXKZ2QQAGiQ(Lcom/venter/hopweb/ideasky/IdeaCard;ILcom/venter/hopweb/ideasky/IdeaSkyAdapter;Lcom/venter/hopweb/ideasky/ShortInfModel;Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;)V

    return-void
.end method

###### Class com.venter.hopweb.ideasky.IdeaSkyAdapter$$ExternalSyntheticLambda1 (com.venter.hopweb.ideasky.IdeaSkyAdapter$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;

    iput p2, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda1;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;

    iget v1, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda1;->f$1:I

    invoke-static {v0, v1, p1}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->$r8$lambda$zFafXxLW8xEWC-ZBQhf5bptcG1c(Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;ILandroid/view/View;)V

    return-void
.end method

###### Class com.venter.hopweb.ideasky.IdeaSkyAdapter$$ExternalSyntheticLambda2 (com.venter.hopweb.ideasky.IdeaSkyAdapter$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;

.field public final synthetic f$2:Lcom/venter/hopweb/ideasky/IdeaCard;

.field public final synthetic f$3:Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;


# direct methods
.method public synthetic constructor <init>(ILcom/venter/hopweb/ideasky/IdeaSkyAdapter;Lcom/venter/hopweb/ideasky/IdeaCard;Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda2;->f$0:I

    iput-object p2, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda2;->f$1:Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;

    iput-object p3, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda2;->f$2:Lcom/venter/hopweb/ideasky/IdeaCard;

    iput-object p4, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda2;->f$3:Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda2;->f$0:I

    iget-object v1, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda2;->f$1:Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;

    iget-object v2, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda2;->f$2:Lcom/venter/hopweb/ideasky/IdeaCard;

    iget-object v3, p0, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$$ExternalSyntheticLambda2;->f$3:Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;

    invoke-static {v0, v1, v2, v3}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;->$r8$lambda$sVDEriGdqx1RhY2g6QGHAnZYLUw(ILcom/venter/hopweb/ideasky/IdeaSkyAdapter;Lcom/venter/hopweb/ideasky/IdeaCard;Lcom/venter/hopweb/ideasky/IdeaSkyAdapter$ViewHolder;)V

    return-void
.end method
