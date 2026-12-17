###### Class com.venter.hopweb.explorer.ExplorerView (com.venter.hopweb.explorer.ExplorerView)
.class public Lcom/venter/hopweb/explorer/ExplorerView;
.super Landroidx/recyclerview/widget/RecyclerView;
.source "ExplorerView.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nExplorerView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ExplorerView.kt\ncom/venter/hopweb/explorer/ExplorerView\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n*L\n1#1,129:1\n6143#2,2:130\n37#3,2:132\n37#3,2:134\n*S KotlinDebug\n*F\n+ 1 ExplorerView.kt\ncom/venter/hopweb/explorer/ExplorerView\n*L\n67#1:130,2\n92#1:132,2\n94#1:134,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0008\u0016\u0018\u00002\u00020\u0001B\u000f\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004B\u0017\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0007B\u001f\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0002\u0010\nJ\u001e\u0010,\u001a\u00020-2\u0008\u0008\u0002\u0010.\u001a\u00020\u001c2\n\u0008\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u0016JP\u0010/\u001a\u00020-2\u0006\u0010+\u001a\u00020\u001c2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&2\u0006\u0010!\u001a\u00020\"2\u0006\u0010*\u001a\u00020(2\u0006\u0010)\u001a\u00020(2\u0006\u0010\'\u001a\u00020(2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u000f\u001a\u00020\u000eH\u0016J\u0008\u00100\u001a\u00020-H\u0016R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082.\u00a2\u0006\u0002\n\u0000R+\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\r\u001a\u00020\u000e8B@BX\u0082\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0013\u0010\u0014\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001c\u0010\u0015\u001a\u0004\u0018\u00010\u0016X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018\"\u0004\u0008\u0019\u0010\u001aR\u001a\u0010\u001b\u001a\u00020\u001cX\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001d\u0010\u001e\"\u0004\u0008\u001f\u0010 R\u000e\u0010!\u001a\u00020\"X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020$X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010%\u001a\u00020&X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\'\u001a\u00020(X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010)\u001a\u00020(X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020(X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010+\u001a\u00020\u001cX\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u00061"
    }
    d2 = {
        "Lcom/venter/hopweb/explorer/ExplorerView;",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "attributeSet",
        "Landroid/util/AttributeSet;",
        "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
        "int",
        "",
        "(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
        "handler",
        "Landroid/os/Handler;",
        "<set-?>",
        "",
        "isNightTheme",
        "()Z",
        "setNightTheme",
        "(Z)V",
        "isNightTheme$delegate",
        "Lkotlin/properties/ReadWriteProperty;",
        "nameFilter",
        "",
        "getNameFilter",
        "()Ljava/lang/String;",
        "setNameFilter",
        "(Ljava/lang/String;)V",
        "nowDirectoryFile",
        "Ljava/io/File;",
        "getNowDirectoryFile",
        "()Ljava/io/File;",
        "setNowDirectoryFile",
        "(Ljava/io/File;)V",
        "onExplorerNavigateListener",
        "Lcom/venter/hopweb/explorer/OnExplorerNavigateListener;",
        "onItemClickListener",
        "Lcom/venter/hopweb/explorer/OnItemClickListener;",
        "onItemLongClickListener",
        "Lcom/venter/hopweb/explorer/OnItemLongClickListener;",
        "onLoadFinishButNoFilesRunnable",
        "Ljava/lang/Runnable;",
        "onLoadFinishRunnable",
        "onLoadingFilesRunnable",
        "projectRootDirectory",
        "go",
        "",
        "targetFolder",
        "initialize",
        "refresh",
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


# static fields
.field static final synthetic $$delegatedProperties:[Lkotlin/reflect/KProperty;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lkotlin/reflect/KProperty<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private handler:Landroid/os/Handler;

.field private final isNightTheme$delegate:Lkotlin/properties/ReadWriteProperty;

.field private nameFilter:Ljava/lang/String;

.field public nowDirectoryFile:Ljava/io/File;

.field private onExplorerNavigateListener:Lcom/venter/hopweb/explorer/OnExplorerNavigateListener;

.field private onItemClickListener:Lcom/venter/hopweb/explorer/OnItemClickListener;

.field private onItemLongClickListener:Lcom/venter/hopweb/explorer/OnItemLongClickListener;

.field private onLoadFinishButNoFilesRunnable:Ljava/lang/Runnable;

.field private onLoadFinishRunnable:Ljava/lang/Runnable;

.field private onLoadingFilesRunnable:Ljava/lang/Runnable;

.field private projectRootDirectory:Ljava/io/File;


# direct methods
.method public static synthetic $r8$lambda$FYN8u0Q_GyA7QNVu5PokaLsBV5o(Ljava/io/File;Ljava/lang/String;Lcom/venter/hopweb/explorer/ExplorerView;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/venter/hopweb/explorer/ExplorerView;->go$lambda$2(Ljava/io/File;Ljava/lang/String;Lcom/venter/hopweb/explorer/ExplorerView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ssvH-YPc5KF5v0skYG_zjFKunh0(Lcom/venter/hopweb/explorer/ExplorerView;Lcom/venter/hopweb/explorer/ExplorerAdapter;Ljava/util/List;Ljava/util/List;)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/venter/hopweb/explorer/ExplorerView;->go$lambda$2$lambda$1(Lcom/venter/hopweb/explorer/ExplorerView;Lcom/venter/hopweb/explorer/ExplorerAdapter;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 6

    const/4 v0, 0x1

    new-array v0, v0, [Lkotlin/reflect/KProperty;

    .line 28
    new-instance v1, Lkotlin/jvm/internal/MutablePropertyReference1Impl;

    const-string v2, "isNightTheme"

    const-string v3, "isNightTheme()Z"

    const-class v4, Lcom/venter/hopweb/explorer/ExplorerView;

    const/4 v5, 0x0

    invoke-direct {v1, v4, v2, v3, v5}, Lkotlin/jvm/internal/MutablePropertyReference1Impl;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    check-cast v1, Lkotlin/jvm/internal/MutablePropertyReference1;

    invoke-static {v1}, Lkotlin/jvm/internal/Reflection;->mutableProperty1(Lkotlin/jvm/internal/MutablePropertyReference1;)Lkotlin/reflect/KMutableProperty1;

    move-result-object v1

    check-cast v1, Lkotlin/reflect/KProperty;

    aput-object v1, v0, v5

    sput-object v0, Lcom/venter/hopweb/explorer/ExplorerView;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    .line 28
    sget-object p1, Lkotlin/properties/Delegates;->INSTANCE:Lkotlin/properties/Delegates;

    invoke-virtual {p1}, Lkotlin/properties/Delegates;->notNull()Lkotlin/properties/ReadWriteProperty;

    move-result-object p1

    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerView;->isNightTheme$delegate:Lkotlin/properties/ReadWriteProperty;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "attributeSet"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 28
    sget-object p1, Lkotlin/properties/Delegates;->INSTANCE:Lkotlin/properties/Delegates;

    invoke-virtual {p1}, Lkotlin/properties/Delegates;->notNull()Lkotlin/properties/ReadWriteProperty;

    move-result-object p1

    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerView;->isNightTheme$delegate:Lkotlin/properties/ReadWriteProperty;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "attributeSet"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 28
    sget-object p1, Lkotlin/properties/Delegates;->INSTANCE:Lkotlin/properties/Delegates;

    invoke-virtual {p1}, Lkotlin/properties/Delegates;->notNull()Lkotlin/properties/ReadWriteProperty;

    move-result-object p1

    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerView;->isNightTheme$delegate:Lkotlin/properties/ReadWriteProperty;

    return-void
.end method

.method public static final synthetic access$getOnItemClickListener$p(Lcom/venter/hopweb/explorer/ExplorerView;)Lcom/venter/hopweb/explorer/OnItemClickListener;
    .registers 1

    .line 13
    iget-object p0, p0, Lcom/venter/hopweb/explorer/ExplorerView;->onItemClickListener:Lcom/venter/hopweb/explorer/OnItemClickListener;

    return-object p0
.end method

.method public static synthetic go$default(Lcom/venter/hopweb/explorer/ExplorerView;Ljava/io/File;Ljava/lang/String;ILjava/lang/Object;)V
    .registers 6

    if-nez p4, :cond_1a

    and-int/lit8 p4, p3, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_11

    .line 57
    iget-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerView;->projectRootDirectory:Ljava/io/File;

    if-nez p1, :cond_11

    const-string p1, "projectRootDirectory"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v0

    :cond_11
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_16

    move-object p2, v0

    :cond_16
    invoke-virtual {p0, p1, p2}, Lcom/venter/hopweb/explorer/ExplorerView;->go(Ljava/io/File;Ljava/lang/String;)V

    return-void

    :cond_1a
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: go"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static final go$lambda$2(Ljava/io/File;Ljava/lang/String;Lcom/venter/hopweb/explorer/ExplorerView;)V
    .registers 21

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const-string v2, "$targetFolder"

    move-object/from16 v3, p0

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "this$0"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    new-instance v2, Lcom/venter/hopweb/explorer/ExplorerFileModel;

    const-string v4, ".."

    sget-object v5, Lcom/venter/hopweb/explorer/FileType;->TEXT:Lcom/venter/hopweb/explorer/FileType;

    invoke-direct {v2, v4, v4, v5}, Lcom/venter/hopweb/explorer/ExplorerFileModel;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/venter/hopweb/explorer/FileType;)V

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 66
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_31

    .line 130
    array-length v4, v3

    const/4 v5, 0x1

    if-le v4, v5, :cond_31

    new-instance v4, Lcom/venter/hopweb/explorer/ExplorerView$go$lambda$2$$inlined$sortBy$1;

    invoke-direct {v4}, Lcom/venter/hopweb/explorer/ExplorerView$go$lambda$2$$inlined$sortBy$1;-><init>()V

    check-cast v4, Ljava/util/Comparator;

    invoke-static {v3, v4}, Lkotlin/collections/ArraysKt;->sortWith([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 71
    :cond_31
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/List;

    .line 72
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/List;

    const/4 v6, 0x0

    if-eqz v3, :cond_a7

    .line 76
    array-length v7, v3

    move v8, v6

    :goto_44
    if-ge v8, v7, :cond_a7

    aget-object v9, v3, v8

    if-eqz v0, :cond_8a

    .line 78
    move-object v10, v0

    check-cast v10, Ljava/lang/CharSequence;

    invoke-static {v10}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, ""

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_8a

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "file.name"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "this as java.lang.String).toLowerCase(Locale.ROOT)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v12, v10

    check-cast v12, Ljava/lang/CharSequence;

    .line 79
    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x6

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v10

    const/4 v11, -0x1

    if-eq v10, v11, :cond_a4

    .line 81
    :cond_8a
    sget-object v10, Lcom/venter/hopweb/explorer/ExplorerFileModel;->Companion:Lcom/venter/hopweb/explorer/ExplorerFileModel$Companion;

    const-string v11, "file"

    invoke-static {v9, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Lcom/venter/hopweb/explorer/ExplorerFileModel$Companion;->getFileModel(Ljava/io/File;)Lcom/venter/hopweb/explorer/ExplorerFileModel;

    move-result-object v9

    .line 83
    invoke-virtual {v9}, Lcom/venter/hopweb/explorer/ExplorerFileModel;->getType()Lcom/venter/hopweb/explorer/FileType;

    move-result-object v10

    sget-object v11, Lcom/venter/hopweb/explorer/FileType;->FOLDER:Lcom/venter/hopweb/explorer/FileType;

    if-ne v10, v11, :cond_a1

    .line 84
    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a4

    .line 86
    :cond_a1
    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a4
    :goto_a4
    add-int/lit8 v8, v8, 0x1

    goto :goto_44

    .line 91
    :cond_a7
    invoke-virtual/range {p2 .. p2}, Lcom/venter/hopweb/explorer/ExplorerView;->getNowDirectoryFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-object v3, v1, Lcom/venter/hopweb/explorer/ExplorerView;->projectRootDirectory:Ljava/io/File;

    const/4 v7, 0x0

    if-nez v3, :cond_ba

    const-string v3, "projectRootDirectory"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v7

    :cond_ba
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d9

    .line 92
    move-object v0, v4

    check-cast v0, Ljava/util/Collection;

    move-object v2, v5

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    new-array v2, v6, [Lcom/venter/hopweb/explorer/ExplorerFileModel;

    .line 133
    invoke-interface {v0, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/venter/hopweb/explorer/ExplorerFileModel;

    goto :goto_f5

    .line 94
    :cond_d9
    check-cast v2, Ljava/util/Collection;

    move-object v0, v4

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    move-object v2, v5

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    new-array v2, v6, [Lcom/venter/hopweb/explorer/ExplorerFileModel;

    .line 135
    invoke-interface {v0, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/venter/hopweb/explorer/ExplorerFileModel;

    .line 96
    :goto_f5
    new-instance v2, Lcom/venter/hopweb/explorer/ExplorerAdapter;

    invoke-direct/range {p2 .. p2}, Lcom/venter/hopweb/explorer/ExplorerView;->isNightTheme()Z

    move-result v3

    .line 97
    new-instance v6, Lcom/venter/hopweb/explorer/ExplorerView$go$1$fileAdapter$1;

    invoke-direct {v6, v1}, Lcom/venter/hopweb/explorer/ExplorerView$go$1$fileAdapter$1;-><init>(Lcom/venter/hopweb/explorer/ExplorerView;)V

    check-cast v6, Lcom/venter/hopweb/explorer/OnItemClickListener;

    .line 109
    iget-object v8, v1, Lcom/venter/hopweb/explorer/ExplorerView;->onItemLongClickListener:Lcom/venter/hopweb/explorer/OnItemLongClickListener;

    if-nez v8, :cond_10c

    const-string v8, "onItemLongClickListener"

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v8, v7

    .line 96
    :cond_10c
    invoke-direct {v2, v3, v0, v6, v8}, Lcom/venter/hopweb/explorer/ExplorerAdapter;-><init>(Z[Lcom/venter/hopweb/explorer/ExplorerFileModel;Lcom/venter/hopweb/explorer/OnItemClickListener;Lcom/venter/hopweb/explorer/OnItemLongClickListener;)V

    .line 111
    iget-object v0, v1, Lcom/venter/hopweb/explorer/ExplorerView;->handler:Landroid/os/Handler;

    if-nez v0, :cond_119

    const-string v0, "handler"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_11a

    :cond_119
    move-object v7, v0

    :goto_11a
    new-instance v0, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda1;

    invoke-direct {v0, v1, v2, v4, v5}, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda1;-><init>(Lcom/venter/hopweb/explorer/ExplorerView;Lcom/venter/hopweb/explorer/ExplorerAdapter;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v7, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static final go$lambda$2$lambda$1(Lcom/venter/hopweb/explorer/ExplorerView;Lcom/venter/hopweb/explorer/ExplorerAdapter;Ljava/util/List;Ljava/util/List;)V
    .registers 5

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$fileAdapter"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$foldersList"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$filesList"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 112
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/explorer/ExplorerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 113
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p2

    add-int/2addr p1, p2

    const/4 p2, 0x0

    if-nez p1, :cond_34

    .line 115
    iget-object p0, p0, Lcom/venter/hopweb/explorer/ExplorerView;->onLoadFinishButNoFilesRunnable:Ljava/lang/Runnable;

    if-nez p0, :cond_2f

    const-string p0, "onLoadFinishButNoFilesRunnable"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_30

    :cond_2f
    move-object p2, p0

    :goto_30
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    goto :goto_42

    .line 119
    :cond_34
    iget-object p0, p0, Lcom/venter/hopweb/explorer/ExplorerView;->onLoadFinishRunnable:Ljava/lang/Runnable;

    if-nez p0, :cond_3e

    const-string p0, "onLoadFinishRunnable"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_3f

    :cond_3e
    move-object p2, p0

    :goto_3f
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    :goto_42
    return-void
.end method

.method private final isNightTheme()Z
    .registers 4

    .line 28
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerView;->isNightTheme$delegate:Lkotlin/properties/ReadWriteProperty;

    sget-object v1, Lcom/venter/hopweb/explorer/ExplorerView;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Lkotlin/properties/ReadWriteProperty;->getValue(Ljava/lang/Object;Lkotlin/reflect/KProperty;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private final setNightTheme(Z)V
    .registers 5

    .line 28
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerView;->isNightTheme$delegate:Lkotlin/properties/ReadWriteProperty;

    sget-object v1, Lcom/venter/hopweb/explorer/ExplorerView;->$$delegatedProperties:[Lkotlin/reflect/KProperty;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p0, v1, p1}, Lkotlin/properties/ReadWriteProperty;->setValue(Ljava/lang/Object;Lkotlin/reflect/KProperty;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final getNameFilter()Ljava/lang/String;
    .registers 2

    .line 27
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerView;->nameFilter:Ljava/lang/String;

    return-object v0
.end method

.method public final getNowDirectoryFile()Ljava/io/File;
    .registers 2

    .line 30
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const-string v0, "nowDirectoryFile"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public declared-synchronized go(Ljava/io/File;Ljava/lang/String;)V
    .registers 5

    monitor-enter p0

    :try_start_1
    const-string v0, "targetFolder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    iput-object p2, p0, Lcom/venter/hopweb/explorer/ExplorerView;->nameFilter:Ljava/lang/String;

    .line 60
    invoke-virtual {p0, p1}, Lcom/venter/hopweb/explorer/ExplorerView;->setNowDirectoryFile(Ljava/io/File;)V

    .line 61
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerView;->onExplorerNavigateListener:Lcom/venter/hopweb/explorer/OnExplorerNavigateListener;

    const/4 v1, 0x0

    if-nez v0, :cond_16

    const-string v0, "onExplorerNavigateListener"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_16
    invoke-interface {v0, p1}, Lcom/venter/hopweb/explorer/OnExplorerNavigateListener;->onSkip(Ljava/io/File;)V

    .line 62
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerView;->onLoadingFilesRunnable:Ljava/lang/Runnable;

    if-nez v0, :cond_23

    const-string v0, "onLoadingFilesRunnable"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_24

    :cond_23
    move-object v1, v0

    :goto_24
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 63
    new-instance v0, Ljava/lang/Thread;

    .line 122
    new-instance v1, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p2, p0}, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda0;-><init>(Ljava/io/File;Ljava/lang/String;Lcom/venter/hopweb/explorer/ExplorerView;)V

    .line 63
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 122
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_34
    .catchall {:try_start_1 .. :try_end_34} :catchall_36

    .line 123
    monitor-exit p0

    return-void

    :catchall_36
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public initialize(Ljava/io/File;Lcom/venter/hopweb/explorer/OnItemClickListener;Lcom/venter/hopweb/explorer/OnItemLongClickListener;Lcom/venter/hopweb/explorer/OnExplorerNavigateListener;Ljava/lang/Runnable;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/os/Handler;Z)V
    .registers 11

    const-string v0, "projectRootDirectory"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemClickListener"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onItemLongClickListener"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onExplorerNavigateListener"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onLoadingFilesRunnable"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onLoadFinishRunnable"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onLoadFinishButNoFilesRunnable"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "handler"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerView;->projectRootDirectory:Ljava/io/File;

    .line 42
    iput-object p2, p0, Lcom/venter/hopweb/explorer/ExplorerView;->onItemClickListener:Lcom/venter/hopweb/explorer/OnItemClickListener;

    .line 43
    iput-object p3, p0, Lcom/venter/hopweb/explorer/ExplorerView;->onItemLongClickListener:Lcom/venter/hopweb/explorer/OnItemLongClickListener;

    .line 44
    iput-object p4, p0, Lcom/venter/hopweb/explorer/ExplorerView;->onExplorerNavigateListener:Lcom/venter/hopweb/explorer/OnExplorerNavigateListener;

    .line 45
    iput-object p5, p0, Lcom/venter/hopweb/explorer/ExplorerView;->onLoadingFilesRunnable:Ljava/lang/Runnable;

    .line 46
    iput-object p6, p0, Lcom/venter/hopweb/explorer/ExplorerView;->onLoadFinishRunnable:Ljava/lang/Runnable;

    .line 47
    iput-object p7, p0, Lcom/venter/hopweb/explorer/ExplorerView;->onLoadFinishButNoFilesRunnable:Ljava/lang/Runnable;

    .line 48
    iput-object p8, p0, Lcom/venter/hopweb/explorer/ExplorerView;->handler:Landroid/os/Handler;

    .line 49
    invoke-direct {p0, p9}, Lcom/venter/hopweb/explorer/ExplorerView;->setNightTheme(Z)V

    .line 51
    new-instance p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/venter/hopweb/explorer/ExplorerView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {p0, p1}, Lcom/venter/hopweb/explorer/ExplorerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    const/4 p1, 0x0

    const/4 p2, 0x3

    .line 53
    invoke-static {p0, p1, p1, p2, p1}, Lcom/venter/hopweb/explorer/ExplorerView;->go$default(Lcom/venter/hopweb/explorer/ExplorerView;Ljava/io/File;Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public refresh()V
    .registers 3

    .line 127
    invoke-virtual {p0}, Lcom/venter/hopweb/explorer/ExplorerView;->getNowDirectoryFile()Ljava/io/File;

    move-result-object v0

    iget-object v1, p0, Lcom/venter/hopweb/explorer/ExplorerView;->nameFilter:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/venter/hopweb/explorer/ExplorerView;->go(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method public final setNameFilter(Ljava/lang/String;)V
    .registers 2

    .line 27
    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerView;->nameFilter:Ljava/lang/String;

    return-void
.end method

.method public final setNowDirectoryFile(Ljava/io/File;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerView;->nowDirectoryFile:Ljava/io/File;

    return-void
.end method

###### Class com.venter.hopweb.explorer.ExplorerView$$ExternalSyntheticLambda0 (com.venter.hopweb.explorer.ExplorerView$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/io/File;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/venter/hopweb/explorer/ExplorerView;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;Ljava/lang/String;Lcom/venter/hopweb/explorer/ExplorerView;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda0;->f$0:Ljava/io/File;

    iput-object p2, p0, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda0;->f$2:Lcom/venter/hopweb/explorer/ExplorerView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda0;->f$0:Ljava/io/File;

    iget-object v1, p0, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda0;->f$2:Lcom/venter/hopweb/explorer/ExplorerView;

    invoke-static {v0, v1, v2}, Lcom/venter/hopweb/explorer/ExplorerView;->$r8$lambda$FYN8u0Q_GyA7QNVu5PokaLsBV5o(Ljava/io/File;Ljava/lang/String;Lcom/venter/hopweb/explorer/ExplorerView;)V

    return-void
.end method

###### Class com.venter.hopweb.explorer.ExplorerView$$ExternalSyntheticLambda1 (com.venter.hopweb.explorer.ExplorerView$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/venter/hopweb/explorer/ExplorerView;

.field public final synthetic f$1:Lcom/venter/hopweb/explorer/ExplorerAdapter;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/venter/hopweb/explorer/ExplorerView;Lcom/venter/hopweb/explorer/ExplorerAdapter;Ljava/util/List;Ljava/util/List;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/explorer/ExplorerView;

    iput-object p2, p0, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda1;->f$1:Lcom/venter/hopweb/explorer/ExplorerAdapter;

    iput-object p3, p0, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda1;->f$2:Ljava/util/List;

    iput-object p4, p0, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda1;->f$3:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda1;->f$0:Lcom/venter/hopweb/explorer/ExplorerView;

    iget-object v1, p0, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda1;->f$1:Lcom/venter/hopweb/explorer/ExplorerAdapter;

    iget-object v2, p0, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda1;->f$2:Ljava/util/List;

    iget-object v3, p0, Lcom/venter/hopweb/explorer/ExplorerView$$ExternalSyntheticLambda1;->f$3:Ljava/util/List;

    invoke-static {v0, v1, v2, v3}, Lcom/venter/hopweb/explorer/ExplorerView;->$r8$lambda$ssvH-YPc5KF5v0skYG_zjFKunh0(Lcom/venter/hopweb/explorer/ExplorerView;Lcom/venter/hopweb/explorer/ExplorerAdapter;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

###### Class com.venter.hopweb.explorer.ExplorerView$go$1$fileAdapter$1 (com.venter.hopweb.explorer.ExplorerView$go$1$fileAdapter$1)
.class public final Lcom/venter/hopweb/explorer/ExplorerView$go$1$fileAdapter$1;
.super Ljava/lang/Object;
.source "ExplorerView.kt"

# interfaces
.implements Lcom/venter/hopweb/explorer/OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/explorer/ExplorerView;->go(Ljava/io/File;Ljava/lang/String;)V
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
        "com/venter/hopweb/explorer/ExplorerView$go$1$fileAdapter$1",
        "Lcom/venter/hopweb/explorer/OnItemClickListener;",
        "onClick",
        "",
        "fileModelsArray",
        "",
        "Lcom/venter/hopweb/explorer/ExplorerFileModel;",
        "position",
        "",
        "([Lcom/venter/hopweb/explorer/ExplorerFileModel;I)V",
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
.field final synthetic this$0:Lcom/venter/hopweb/explorer/ExplorerView;


# direct methods
.method constructor <init>(Lcom/venter/hopweb/explorer/ExplorerView;)V
    .registers 2

    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerView$go$1$fileAdapter$1;->this$0:Lcom/venter/hopweb/explorer/ExplorerView;

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick([Lcom/venter/hopweb/explorer/ExplorerFileModel;I)V
    .registers 6

    const-string v0, "fileModelsArray"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 99
    aget-object v0, p1, p2

    invoke-virtual {v0}, Lcom/venter/hopweb/explorer/ExplorerFileModel;->getType()Lcom/venter/hopweb/explorer/FileType;

    move-result-object v0

    sget-object v1, Lcom/venter/hopweb/explorer/FileType;->FOLDER:Lcom/venter/hopweb/explorer/FileType;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_22

    .line 101
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerView$go$1$fileAdapter$1;->this$0:Lcom/venter/hopweb/explorer/ExplorerView;

    new-instance v1, Ljava/io/File;

    aget-object p1, p1, p2

    invoke-virtual {p1}, Lcom/venter/hopweb/explorer/ExplorerFileModel;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x2

    invoke-static {v0, v1, v2, p1, v2}, Lcom/venter/hopweb/explorer/ExplorerView;->go$default(Lcom/venter/hopweb/explorer/ExplorerView;Ljava/io/File;Ljava/lang/String;ILjava/lang/Object;)V

    goto :goto_34

    .line 105
    :cond_22
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerView$go$1$fileAdapter$1;->this$0:Lcom/venter/hopweb/explorer/ExplorerView;

    invoke-static {v0}, Lcom/venter/hopweb/explorer/ExplorerView;->access$getOnItemClickListener$p(Lcom/venter/hopweb/explorer/ExplorerView;)Lcom/venter/hopweb/explorer/OnItemClickListener;

    move-result-object v0

    if-nez v0, :cond_30

    const-string v0, "onItemClickListener"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_31

    :cond_30
    move-object v2, v0

    :goto_31
    invoke-interface {v2, p1, p2}, Lcom/venter/hopweb/explorer/OnItemClickListener;->onClick([Lcom/venter/hopweb/explorer/ExplorerFileModel;I)V

    :goto_34
    return-void
.end method

###### Class com.venter.hopweb.explorer.ExplorerView$go$lambda$2$$inlined$sortBy$1 (com.venter.hopweb.explorer.ExplorerView$go$lambda$2$$inlined$sortBy$1)
.class public final Lcom/venter/hopweb/explorer/ExplorerView$go$lambda$2$$inlined$sortBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/venter/hopweb/explorer/ExplorerView;->go(Ljava/io/File;Ljava/lang/String;)V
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 ExplorerView.kt\ncom/venter/hopweb/explorer/ExplorerView\n*L\n1#1,328:1\n68#2:329\n*E\n"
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
