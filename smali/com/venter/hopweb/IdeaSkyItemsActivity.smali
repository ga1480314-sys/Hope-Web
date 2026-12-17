###### Class com.venter.hopweb.IdeaSkyItemsActivity (com.venter.hopweb.IdeaSkyItemsActivity)
.class public final Lcom/venter/hopweb/IdeaSkyItemsActivity;
.super Lcom/venter/hopweb/BaseActivity;
.source "IdeaSkyItemsActivity.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nIdeaSkyItemsActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 IdeaSkyItemsActivity.kt\ncom/venter/hopweb/IdeaSkyItemsActivity\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,263:1\n13600#2,2:264\n*S KotlinDebug\n*F\n+ 1 IdeaSkyItemsActivity.kt\ncom/venter/hopweb/IdeaSkyItemsActivity\n*L\n191#1:264,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0006\u0010\u0012\u001a\u00020\u0013J\u0006\u0010\u0014\u001a\u00020\u0013J\u0006\u0010\u0015\u001a\u00020\u0013J\u0012\u0010\u0016\u001a\u00020\u00132\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0018H\u0014J\u0012\u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\rH\u0016R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u001c"
    }
    d2 = {
        "Lcom/venter/hopweb/IdeaSkyItemsActivity;",
        "Lcom/venter/hopweb/BaseActivity;",
        "()V",
        "binding",
        "Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;",
        "getBinding",
        "()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;",
        "setBinding",
        "(Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;)V",
        "cardHeight",
        "",
        "cardWidth",
        "optionsMenu",
        "Landroid/view/Menu;",
        "getOptionsMenu",
        "()Landroid/view/Menu;",
        "setOptionsMenu",
        "(Landroid/view/Menu;)V",
        "loadGlobalItems",
        "",
        "loadHotItems",
        "loadNewItems",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onCreateOptionsMenu",
        "",
        "menu",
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
.field public binding:Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

.field private cardHeight:I

.field private cardWidth:I

.field private optionsMenu:Landroid/view/Menu;


# direct methods
.method public static synthetic $r8$lambda$5r4w13PWd1ZZiE74Xyd_DNurJSU(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->loadHotItems$lambda$11$lambda$9(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8G74y8CV-BfYFj3pBO7fwQ2DWLc(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->loadGlobalItems$lambda$7(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Bw0qUogOFb3KHA98UXI_NEwetxo(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->loadGlobalItems$lambda$7$lambda$6(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$F5Ir3GNZam45ULOkJjm1GmveEV0(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->loadHotItems$lambda$11(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KHssVZ11-ei8EDHW97d5l5lh2uU(Lcom/venter/hopweb/IdeaSkyItemsActivity;Landroid/view/MenuItem;)Z
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->onCreateOptionsMenu$lambda$13(Lcom/venter/hopweb/IdeaSkyItemsActivity;Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$L_z30oGbx5Saq0IX0DrZHpaFav8(Lcom/venter/hopweb/w/base/ComplementTextLayout;Lcom/venter/hopweb/IdeaSkyItemsActivity;Landroid/content/DialogInterface;I)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->onCreateOptionsMenu$lambda$13$lambda$12(Lcom/venter/hopweb/w/base/ComplementTextLayout;Lcom/venter/hopweb/IdeaSkyItemsActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$YLiscyeoyUx2D_pF4IMdsSUaAVY(Lcom/venter/hopweb/IdeaSkyItemsActivity;Landroid/view/MenuItem;)Z
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->onCreateOptionsMenu$lambda$14(Lcom/venter/hopweb/IdeaSkyItemsActivity;Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$bEz67whBU1tF5_JDVjyEyJozf5c(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->loadGlobalItems$lambda$7$lambda$5(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bJ2zYn40fmYoXXw8oPXaF1e_qyI(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->loadNewItems$lambda$4(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ciYFu7S7pNXSXh4uM6bAfnn97bQ(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->loadNewItems$lambda$4$lambda$2(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V

    return-void
.end method

.method public static synthetic $r8$lambda$p-SAzADZpJAjzh_Pizvlxqee19E(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->loadHotItems$lambda$11$lambda$10(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$t0bn-orYErqZx1IdPiE4Ort8HaA(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->onCreate$lambda$1(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xDgsS_vUoZbVw4qIyd4DM6a1VJk(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->loadNewItems$lambda$4$lambda$3(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xbX0TuRJsNd77xD_zG5jxN0r_iQ(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 1

    invoke-static {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->onCreate$lambda$1$lambda$0(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Lcom/venter/hopweb/BaseActivity;-><init>()V

    return-void
.end method

.method private static final loadGlobalItems$lambda$7(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 152
    :try_start_5
    sget-object v0, Lcom/venter/hopweb/ideasky/ServerHelper;->Companion:Lcom/venter/hopweb/ideasky/ServerHelper$Companion;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/ideasky/ServerHelper$Companion;->getAllItemsJsonArray(Z)Lcom/google/gson/JsonArray;

    move-result-object v0

    .line 154
    new-instance v1, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, v0}, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda6;-><init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_14} :catch_15

    goto :goto_1d

    .line 165
    :catch_15
    new-instance v0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda7;-><init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_1d
    return-void
.end method

.method private static final loadGlobalItems$lambda$7$lambda$5(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V
    .registers 10

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$itemsJsonArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 155
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v7, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;

    move-object v2, p0

    check-cast v2, Landroid/app/Activity;

    .line 156
    iget v4, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->cardWidth:I

    iget v5, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->cardHeight:I

    const/4 v6, 0x1

    move-object v1, v7

    move-object v3, p1

    .line 155
    invoke-direct/range {v1 .. v6}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;-><init>(Landroid/app/Activity;Lcom/google/gson/JsonArray;IIZ)V

    check-cast v7, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v7}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 157
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->progressBar:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 158
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 159
    sget-boolean p1, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-nez p1, :cond_46

    .line 160
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {p0, v0}, Lcom/google/android/material/tabs/TabLayout;->setVisibility(I)V

    :cond_46
    return-void
.end method

.method private static final loadGlobalItems$lambda$7$lambda$6(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 166
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->progressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 167
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 168
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->accidentLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 169
    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-nez v0, :cond_30

    .line 170
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {p0, v1}, Lcom/google/android/material/tabs/TabLayout;->setVisibility(I)V

    :cond_30
    return-void
.end method

.method private static final loadHotItems$lambda$11(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 6

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 187
    :try_start_5
    new-instance v0, Lcom/google/gson/JsonArray;

    invoke-direct {v0}, Lcom/google/gson/JsonArray;-><init>()V

    .line 189
    sget-object v1, Lcom/venter/hopweb/u/Vers;->ideaSkyDownloadSortArray:[I

    if-eqz v1, :cond_30

    .line 191
    sget-object v1, Lcom/venter/hopweb/u/Vers;->ideaSkyDownloadSortArray:[I

    const-string v2, "ideaSkyDownloadSortArray"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 264
    array-length v2, v1

    const/4 v3, 0x0

    :goto_17
    if-ge v3, v2, :cond_27

    aget v4, v1, v3

    .line 192
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v0, v4}, Lcom/google/gson/JsonArray;->add(Ljava/lang/Number;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 195
    :cond_27
    new-instance v1, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_3e

    .line 189
    :cond_30
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_36} :catch_36

    .line 205
    :catch_36
    new-instance v0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda2;-><init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_3e
    return-void
.end method

.method private static final loadHotItems$lambda$11$lambda$10(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 206
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->progressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 207
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 208
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->accidentLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 209
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {p0, v1}, Lcom/google/android/material/tabs/TabLayout;->setVisibility(I)V

    return-void
.end method

.method private static final loadHotItems$lambda$11$lambda$9(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V
    .registers 10

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$itemsJsonArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 196
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v7, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;

    move-object v2, p0

    check-cast v2, Landroid/app/Activity;

    .line 197
    iget v4, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->cardWidth:I

    iget v5, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->cardHeight:I

    const/4 v6, 0x0

    move-object v1, v7

    move-object v3, p1

    .line 196
    invoke-direct/range {v1 .. v6}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;-><init>(Landroid/app/Activity;Lcom/google/gson/JsonArray;IIZ)V

    check-cast v7, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v7}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 198
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->progressBar:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 199
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 200
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {p0, v0}, Lcom/google/android/material/tabs/TabLayout;->setVisibility(I)V

    return-void
.end method

.method private static final loadNewItems$lambda$4(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 116
    :try_start_5
    sget-object v0, Lcom/venter/hopweb/ideasky/ServerHelper;->Companion:Lcom/venter/hopweb/ideasky/ServerHelper$Companion;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/venter/hopweb/ideasky/ServerHelper$Companion;->getAllItemsJsonArray(Z)Lcom/google/gson/JsonArray;

    move-result-object v0

    .line 118
    new-instance v1, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, v0}, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda12;-><init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V

    invoke-virtual {p0, v1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_14} :catch_15

    goto :goto_1d

    .line 128
    :catch_15
    new-instance v0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda13;-><init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    invoke-virtual {p0, v0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_1d
    return-void
.end method

.method private static final loadNewItems$lambda$4$lambda$2(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V
    .registers 10

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$itemsJsonArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 119
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v7, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;

    move-object v2, p0

    check-cast v2, Landroid/app/Activity;

    .line 120
    iget v4, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->cardWidth:I

    iget v5, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->cardHeight:I

    const/4 v6, 0x0

    move-object v1, v7

    move-object v3, p1

    .line 119
    invoke-direct/range {v1 .. v6}, Lcom/venter/hopweb/ideasky/IdeaSkyAdapter;-><init>(Landroid/app/Activity;Lcom/google/gson/JsonArray;IIZ)V

    check-cast v7, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v7}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 121
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->progressBar:Landroid/widget/ProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 122
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 123
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {p0, v0}, Lcom/google/android/material/tabs/TabLayout;->setVisibility(I)V

    return-void
.end method

.method private static final loadNewItems$lambda$4$lambda$3(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->progressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 130
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 131
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->accidentLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 132
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p0

    iget-object p0, p0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {p0, v1}, Lcom/google/android/material/tabs/TabLayout;->setVisibility(I)V

    return-void
.end method

.method private static final onCreate$lambda$1(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->relativeLayout:Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda5;-><init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final onCreate$lambda$1$lambda$0(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 7

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->relativeLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->cardWidth:I

    .line 60
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->relativeLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->cardHeight:I

    .line 62
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/venter/hopweb/u/Utils;->isScreenPotrait(Landroid/content/Context;)Z

    move-result v1

    const/high16 v2, 0x41a00000    # 20.0f

    const/4 v3, 0x2

    if-eqz v1, :cond_47

    .line 64
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v4, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-direct {v4, v0, v3}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 65
    iget v1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->cardWidth:I

    div-int/2addr v1, v3

    invoke-static {v0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->cardWidth:I

    mul-int/2addr v1, v3

    .line 66
    iput v1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->cardHeight:I

    goto :goto_65

    .line 70
    :cond_47
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v1

    iget-object v1, v1, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v4, Landroidx/recyclerview/widget/GridLayoutManager;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v3, v5, v5}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;IIZ)V

    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 72
    iget v1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->cardHeight:I

    div-int/2addr v1, v3

    invoke-static {v0, v2}, Lcom/venter/hopweb/u/Utils;->dp2px(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->cardHeight:I

    .line 73
    div-int/2addr v1, v3

    iput v1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->cardWidth:I

    .line 76
    :goto_65
    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-eqz v0, :cond_6d

    .line 78
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->loadGlobalItems()V

    goto :goto_80

    .line 82
    :cond_6d
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->loadNewItems()V

    .line 84
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    new-instance v1, Lcom/venter/hopweb/IdeaSkyItemsActivity$onCreate$1$1$1;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity$onCreate$1$1$1;-><init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    check-cast v1, Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;

    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout;->addOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;)V

    :goto_80
    return-void
.end method

.method private static final onCreateOptionsMenu$lambda$13(Lcom/venter/hopweb/IdeaSkyItemsActivity;Landroid/view/MenuItem;)Z
    .registers 10

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 226
    new-instance p1, Lcom/venter/hopweb/w/base/ComplementTextLayout;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const v1, 0x7f100156

    .line 227
    invoke-virtual {p0, v1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v1, "getString(R.string.input_rid_to_find)"

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "IDEA-"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p1

    move-object v2, v0

    .line 226
    invoke-direct/range {v1 .. v7}, Lcom/venter/hopweb/w/base/ComplementTextLayout;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 228
    invoke-virtual {p1}, Lcom/venter/hopweb/w/base/ComplementTextLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 230
    new-instance v1, Lcom/venter/hopweb/w/Dl;

    invoke-direct {v1, v0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 231
    iget-object v0, v1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f100116

    .line 232
    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 233
    move-object v2, p1

    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 234
    new-instance v2, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda11;

    invoke-direct {v2, p1, p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda11;-><init>(Lcom/venter/hopweb/w/base/ComplementTextLayout;Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    const p0, 0x104000a

    invoke-virtual {v0, p0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 242
    invoke-virtual {v1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    const/4 p0, 0x1

    return p0
.end method

.method private static final onCreateOptionsMenu$lambda$13$lambda$12(Lcom/venter/hopweb/w/base/ComplementTextLayout;Lcom/venter/hopweb/IdeaSkyItemsActivity;Landroid/content/DialogInterface;I)V
    .registers 5

    const-string p2, "$complementTextLayout"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "this$0"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 235
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ComplementTextLayout;->getText()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, ""

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3a

    .line 237
    new-instance p2, Landroid/content/Intent;

    move-object p3, p1

    check-cast p3, Landroid/content/Context;

    const-class v0, Lcom/venter/hopweb/IdeaSkyDetailActivity;

    invoke-direct {p2, p3, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 238
    invoke-virtual {p0}, Lcom/venter/hopweb/w/base/ComplementTextLayout;->getText()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    const-string p3, "rid"

    invoke-virtual {p2, p3, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 239
    invoke-virtual {p1, p2}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->startActivity(Landroid/content/Intent;)V

    :cond_3a
    return-void
.end method

.method private static final onCreateOptionsMenu$lambda$14(Lcom/venter/hopweb/IdeaSkyItemsActivity;Landroid/view/MenuItem;)Z
    .registers 4

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 253
    new-instance p1, Lcom/venter/hopweb/w/Dl;

    check-cast p0, Landroid/content/Context;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/w/Dl;-><init>(Landroid/content/Context;)V

    .line 254
    iget-object p0, p1, Lcom/venter/hopweb/w/Dl;->builder:Landroidx/appcompat/app/AlertDialog$Builder;

    const v0, 0x7f10001e

    .line 255
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const v0, 0x7f10001f

    .line 256
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p0

    const v0, 0x104000a

    const/4 v1, 0x0

    .line 257
    invoke-virtual {p0, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 258
    invoke-virtual {p1}, Lcom/venter/hopweb/w/Dl;->show()Landroidx/appcompat/app/AlertDialog;

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;
    .registers 2

    .line 25
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->binding:Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "binding"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getOptionsMenu()Landroid/view/Menu;
    .registers 2

    .line 30
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->optionsMenu:Landroid/view/Menu;

    return-object v0
.end method

.method public final loadGlobalItems()V
    .registers 4

    .line 140
    sget-boolean v0, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 141
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->optionsMenu:Landroid/view/Menu;

    if-eqz v0, :cond_21

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    if-eqz v0, :cond_21

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_21

    .line 143
    :cond_13
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->optionsMenu:Landroid/view/Menu;

    if-eqz v0, :cond_21

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    if-eqz v0, :cond_21

    const/4 v2, 0x1

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 145
    :cond_21
    :goto_21
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 146
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 147
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->accidentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 148
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout;->setVisibility(I)V

    .line 150
    new-instance v0, Ljava/lang/Thread;

    .line 173
    new-instance v1, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda0;-><init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    .line 150
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 173
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final loadHotItems()V
    .registers 3

    .line 178
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->optionsMenu:Landroid/view/Menu;

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 180
    :cond_e
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 181
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 182
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->accidentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 183
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout;->setVisibility(I)V

    .line 185
    new-instance v0, Ljava/lang/Thread;

    .line 212
    new-instance v1, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda3;-><init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    .line 185
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 212
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final loadNewItems()V
    .registers 3

    .line 107
    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->optionsMenu:Landroid/view/Menu;

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    if-eqz v0, :cond_e

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 109
    :cond_e
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 110
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->recycleView:Landroidx/recyclerview/widget/RecyclerView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 111
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->accidentLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 112
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v0, v1}, Lcom/google/android/material/tabs/TabLayout;->setVisibility(I)V

    .line 114
    new-instance v0, Ljava/lang/Thread;

    .line 135
    new-instance v1, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda8;-><init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    .line 114
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 135
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    .line 32
    invoke-super {p0, p1}, Lcom/venter/hopweb/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 33
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    invoke-static {p1}, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->inflate(Landroid/view/LayoutInflater;)Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p1

    const-string v0, "inflate(layoutInflater)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->setBinding(Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;)V

    .line 34
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p1

    invoke-virtual {p1}, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->setContentView(Landroid/view/View;)V

    .line 36
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 37
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->toolbar:Landroidx/appcompat/widget/Toolbar;

    iget v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->statusBarHeight:I

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0, v1, v1}, Landroidx/appcompat/widget/Toolbar;->setPadding(IIII)V

    const/4 p1, 0x0

    .line 38
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 40
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout;->newTab()Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object p1

    const v0, 0x7f100139

    invoke-virtual {p1, v0}, Lcom/google/android/material/tabs/TabLayout$Tab;->setText(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object p1

    const-string v0, "HOT"

    invoke-virtual {p1, v0}, Lcom/google/android/material/tabs/TabLayout$Tab;->setTag(Ljava/lang/Object;)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object p1

    const-string v0, "binding.tabLayout.newTab\u2026string.hot).setTag(\"HOT\")"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v0}, Lcom/google/android/material/tabs/TabLayout;->newTab()Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    const v2, 0x7f1001e3

    invoke-virtual {v0, v2}, Lcom/google/android/material/tabs/TabLayout$Tab;->setText(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    const-string v2, "NEW"

    invoke-virtual {v0, v2}, Lcom/google/android/material/tabs/TabLayout$Tab;->setTag(Ljava/lang/Object;)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v0

    const-string v2, "binding.tabLayout.newTab\u2026tring.new_).setTag(\"NEW\")"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v2

    iget-object v2, v2, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v2}, Lcom/google/android/material/tabs/TabLayout;->newTab()Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v2

    const v3, 0x7f10012b

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout$Tab;->setText(I)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v2

    const-string v3, "GLOBAL"

    invoke-virtual {v2, v3}, Lcom/google/android/material/tabs/TabLayout$Tab;->setTag(Ljava/lang/Object;)Lcom/google/android/material/tabs/TabLayout$Tab;

    move-result-object v2

    const-string v3, "binding.tabLayout.newTab\u2026global_).setTag(\"GLOBAL\")"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    sget-boolean v3, Lcom/venter/hopweb/u/Vers;->isGlobal:Z

    if-nez v3, :cond_af

    .line 47
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v3

    iget-object v3, v3, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    const/4 v4, 0x1

    invoke-virtual {v3, v0, v1, v4}, Lcom/google/android/material/tabs/TabLayout;->addTab(Lcom/google/android/material/tabs/TabLayout$Tab;IZ)V

    .line 48
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object v0

    iget-object v0, v0, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v0, p1, v4, v1}, Lcom/google/android/material/tabs/TabLayout;->addTab(Lcom/google/android/material/tabs/TabLayout$Tab;IZ)V

    .line 49
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    const/4 v0, 0x2

    invoke-virtual {p1, v2, v0, v1}, Lcom/google/android/material/tabs/TabLayout;->addTab(Lcom/google/android/material/tabs/TabLayout$Tab;IZ)V

    goto :goto_ba

    .line 53
    :cond_af
    invoke-virtual {p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->getBinding()Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    move-result-object p1

    iget-object p1, p1, Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;->tabLayout:Lcom/google/android/material/tabs/TabLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/google/android/material/tabs/TabLayout;->setVisibility(I)V

    .line 57
    :goto_ba
    sget-object p1, Lcom/venter/hopweb/ideasky/ServerHelper;->Companion:Lcom/venter/hopweb/ideasky/ServerHelper$Companion;

    new-instance v0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda4;-><init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    invoke-virtual {p1, v0}, Lcom/venter/hopweb/ideasky/ServerHelper$Companion;->applyDownloadMap(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 8

    .line 215
    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->optionsMenu:Landroid/view/Menu;

    .line 217
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const v0, 0x7f10014f

    const/4 v1, 0x0

    invoke-interface {p1, v1, v1, v1, v0}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v0

    const v2, 0x7f100116

    const/4 v3, 0x1

    .line 218
    invoke-interface {p1, v1, v3, v3, v2}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object p1

    .line 220
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const v2, 0x7f070141

    invoke-static {v1, v2}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 221
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    const v4, 0x7f05001c

    .line 222
    invoke-static {v1, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 223
    invoke-interface {p1, v2}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    .line 224
    invoke-interface {p1, v3}, Landroid/view/MenuItem;->setShowAsAction(I)V

    .line 225
    new-instance v2, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda9;-><init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    invoke-interface {p1, v2}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    const p1, 0x7f0700d9

    .line 247
    invoke-static {v1, p1}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 248
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 249
    invoke-static {v1, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 250
    invoke-interface {v0, p1}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    .line 251
    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setShowAsAction(I)V

    .line 252
    new-instance p1, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda10;

    invoke-direct {p1, p0}, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda10;-><init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    invoke-interface {v0, p1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    return v3
.end method

.method public final setBinding(Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->binding:Lcom/venter/hopweb/databinding/IdeaSkyItemsActivityBinding;

    return-void
.end method

.method public final setOptionsMenu(Landroid/view/Menu;)V
    .registers 2

    .line 30
    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity;->optionsMenu:Landroid/view/Menu;

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda0 (com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda0;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    invoke-static {v0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->$r8$lambda$8G74y8CV-BfYFj3pBO7fwQ2DWLc(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda1 (com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

.field public final synthetic f$1:Lcom/google/gson/JsonArray;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    iput-object p2, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda1;->f$1:Lcom/google/gson/JsonArray;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    iget-object v1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda1;->f$1:Lcom/google/gson/JsonArray;

    invoke-static {v0, v1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->$r8$lambda$5r4w13PWd1ZZiE74Xyd_DNurJSU(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda10 (com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda10)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda10;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda10;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->$r8$lambda$YLiscyeoyUx2D_pF4IMdsSUaAVY(Lcom/venter/hopweb/IdeaSkyItemsActivity;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda11 (com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda11)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/w/base/ComplementTextLayout;

.field public final synthetic f$1:Lcom/venter/hopweb/IdeaSkyItemsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/w/base/ComplementTextLayout;Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda11;->f$0:Lcom/venter/hopweb/w/base/ComplementTextLayout;

    iput-object p2, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda11;->f$1:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda11;->f$0:Lcom/venter/hopweb/w/base/ComplementTextLayout;

    iget-object v1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda11;->f$1:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    invoke-static {v0, v1, p1, p2}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->$r8$lambda$L_z30oGbx5Saq0IX0DrZHpaFav8(Lcom/venter/hopweb/w/base/ComplementTextLayout;Lcom/venter/hopweb/IdeaSkyItemsActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda12 (com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda12)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

.field public final synthetic f$1:Lcom/google/gson/JsonArray;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda12;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    iput-object p2, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda12;->f$1:Lcom/google/gson/JsonArray;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda12;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    iget-object v1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda12;->f$1:Lcom/google/gson/JsonArray;

    invoke-static {v0, v1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->$r8$lambda$ciYFu7S7pNXSXh4uM6bAfnn97bQ(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda13 (com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda13)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda13;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda13;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    invoke-static {v0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->$r8$lambda$xDgsS_vUoZbVw4qIyd4DM6a1VJk(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda2 (com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda2;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    invoke-static {v0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->$r8$lambda$p-SAzADZpJAjzh_Pizvlxqee19E(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda3 (com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda3;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    invoke-static {v0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->$r8$lambda$F5Ir3GNZam45ULOkJjm1GmveEV0(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda4 (com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda4;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    invoke-static {v0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->$r8$lambda$t0bn-orYErqZx1IdPiE4Ort8HaA(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda5 (com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda5;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda5;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    invoke-static {v0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->$r8$lambda$xbX0TuRJsNd77xD_zG5jxN0r_iQ(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda6 (com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda6)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

.field public final synthetic f$1:Lcom/google/gson/JsonArray;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda6;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    iput-object p2, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda6;->f$1:Lcom/google/gson/JsonArray;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda6;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    iget-object v1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda6;->f$1:Lcom/google/gson/JsonArray;

    invoke-static {v0, v1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->$r8$lambda$bEz67whBU1tF5_JDVjyEyJozf5c(Lcom/venter/hopweb/IdeaSkyItemsActivity;Lcom/google/gson/JsonArray;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda7 (com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda7)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda7;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda7;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    invoke-static {v0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->$r8$lambda$Bw0qUogOFb3KHA98UXI_NEwetxo(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda8 (com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda8)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda8;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda8;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    invoke-static {v0}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->$r8$lambda$bJ2zYn40fmYoXXw8oPXaF1e_qyI(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V

    return-void
.end method

###### Class com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda9 (com.venter.hopweb.IdeaSkyItemsActivity$$ExternalSyntheticLambda9)
.class public final synthetic Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda9;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 3

    iget-object v0, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$$ExternalSyntheticLambda9;->f$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    invoke-static {v0, p1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->$r8$lambda$KHssVZ11-ei8EDHW97d5l5lh2uU(Lcom/venter/hopweb/IdeaSkyItemsActivity;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class com.venter.hopweb.IdeaSkyItemsActivity$onCreate$1$1$1 (com.venter.hopweb.IdeaSkyItemsActivity$onCreate$1$1$1)
.class public final Lcom/venter/hopweb/IdeaSkyItemsActivity$onCreate$1$1$1;
.super Ljava/lang/Object;
.source "IdeaSkyItemsActivity.kt"

# interfaces
.implements Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/IdeaSkyItemsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0012\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u0006\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u0007\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/venter/hopweb/IdeaSkyItemsActivity$onCreate$1$1$1",
        "Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;",
        "onTabReselected",
        "",
        "tab",
        "Lcom/google/android/material/tabs/TabLayout$Tab;",
        "onTabSelected",
        "onTabUnselected",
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
.field final synthetic this$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/IdeaSkyItemsActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$onCreate$1$1$1;->this$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTabReselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .registers 2

    return-void
.end method

.method public onTabSelected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .registers 3

    .line 86
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/google/android/material/tabs/TabLayout$Tab;->getTag()Ljava/lang/Object;

    move-result-object p1

    const-string v0, "HOT"

    .line 87
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$onCreate$1$1$1;->this$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    invoke-virtual {p1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->loadHotItems()V

    goto :goto_30

    :cond_15
    const-string v0, "NEW"

    .line 88
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$onCreate$1$1$1;->this$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    invoke-virtual {p1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->loadNewItems()V

    goto :goto_30

    :cond_23
    const-string v0, "GLOBAL"

    .line 89
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_30

    iget-object p1, p0, Lcom/venter/hopweb/IdeaSkyItemsActivity$onCreate$1$1$1;->this$0:Lcom/venter/hopweb/IdeaSkyItemsActivity;

    invoke-virtual {p1}, Lcom/venter/hopweb/IdeaSkyItemsActivity;->loadGlobalItems()V

    :cond_30
    :goto_30
    return-void
.end method

.method public onTabUnselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    .registers 2

    return-void
.end method
