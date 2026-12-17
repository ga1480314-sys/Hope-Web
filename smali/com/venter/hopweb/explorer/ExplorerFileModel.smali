###### Class com.venter.hopweb.explorer.ExplorerFileModel (com.venter.hopweb.explorer.ExplorerFileModel)
.class public final Lcom/venter/hopweb/explorer/ExplorerFileModel;
.super Ljava/lang/Object;
.source "ExplorerFileModel.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/hopweb/explorer/ExplorerFileModel$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0018\u0000 \r2\u00020\u0001:\u0001\rB\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/venter/hopweb/explorer/ExplorerFileModel;",
        "",
        "name",
        "",
        "path",
        "type",
        "Lcom/venter/hopweb/explorer/FileType;",
        "(Ljava/lang/String;Ljava/lang/String;Lcom/venter/hopweb/explorer/FileType;)V",
        "getName",
        "()Ljava/lang/String;",
        "getPath",
        "getType",
        "()Lcom/venter/hopweb/explorer/FileType;",
        "Companion",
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
.field public static final Companion:Lcom/venter/hopweb/explorer/ExplorerFileModel$Companion;


# instance fields
.field private final name:Ljava/lang/String;

.field private final path:Ljava/lang/String;

.field private final type:Lcom/venter/hopweb/explorer/FileType;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/venter/hopweb/explorer/ExplorerFileModel$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/venter/hopweb/explorer/ExplorerFileModel$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/venter/hopweb/explorer/ExplorerFileModel;->Companion:Lcom/venter/hopweb/explorer/ExplorerFileModel$Companion;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/venter/hopweb/explorer/FileType;)V
    .registers 5

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "type"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/venter/hopweb/explorer/ExplorerFileModel;->name:Ljava/lang/String;

    .line 17
    iput-object p2, p0, Lcom/venter/hopweb/explorer/ExplorerFileModel;->path:Ljava/lang/String;

    .line 18
    iput-object p3, p0, Lcom/venter/hopweb/explorer/ExplorerFileModel;->type:Lcom/venter/hopweb/explorer/FileType;

    return-void
.end method


# virtual methods
.method public final getName()Ljava/lang/String;
    .registers 2

    .line 16
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerFileModel;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getPath()Ljava/lang/String;
    .registers 2

    .line 17
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerFileModel;->path:Ljava/lang/String;

    return-object v0
.end method

.method public final getType()Lcom/venter/hopweb/explorer/FileType;
    .registers 2

    .line 18
    iget-object v0, p0, Lcom/venter/hopweb/explorer/ExplorerFileModel;->type:Lcom/venter/hopweb/explorer/FileType;

    return-object v0
.end method

###### Class com.venter.hopweb.explorer.ExplorerFileModel.Companion (com.venter.hopweb.explorer.ExplorerFileModel$Companion)
.class public final Lcom/venter/hopweb/explorer/ExplorerFileModel$Companion;
.super Ljava/lang/Object;
.source "ExplorerFileModel.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/hopweb/explorer/ExplorerFileModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nExplorerFileModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ExplorerFileModel.kt\ncom/venter/hopweb/explorer/ExplorerFileModel$Companion\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,46:1\n13579#2,2:47\n*S KotlinDebug\n*F\n+ 1 ExplorerFileModel.kt\ncom/venter/hopweb/explorer/ExplorerFileModel$Companion\n*L\n25#1:47,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nJ\u0010\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0005\u001a\u00020\u0006H\u0002\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/venter/hopweb/explorer/ExplorerFileModel$Companion;",
        "",
        "()V",
        "getFileModel",
        "Lcom/venter/hopweb/explorer/ExplorerFileModel;",
        "file",
        "Ljava/io/File;",
        "getTextFileType",
        "Ltextwarrior/common/Language$Type;",
        "path",
        "",
        "isFileImage",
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


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/venter/hopweb/explorer/ExplorerFileModel$Companion;-><init>()V

    return-void
.end method

.method private final isFileImage(Ljava/io/File;)Z
    .registers 10

    .line 24
    sget-object v0, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v0, v0, Lcom/venter/hopweb/u/Vers;->imgType:[Ljava/lang/String;

    const-string v1, "i.imgType"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, [Ljava/lang/Object;

    sget-object v1, Lcom/venter/hopweb/u/Vers;->i:Lcom/venter/hopweb/u/Vers;

    iget-object v1, v1, Lcom/venter/hopweb/u/Vers;->webImgType:[Ljava/lang/String;

    const-string v2, "i.webImgType"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lkotlin/collections/ArraysKt;->plus([Ljava/lang/Object;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 47
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_1f
    if-ge v3, v1, :cond_49

    aget-object v4, v0, v3

    .line 26
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    const-string v6, "file.path"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "this as java.lang.String).toLowerCase(Locale.ROOT)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "it"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static {v5, v4, v2, v6, v7}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_46

    const/4 p1, 0x1

    return p1

    :cond_46
    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    :cond_49
    return v2
.end method


# virtual methods
.method public final getFileModel(Ljava/io/File;)Lcom/venter/hopweb/explorer/ExplorerFileModel;
    .registers 6

    const-string v0, "file"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_e

    sget-object v0, Lcom/venter/hopweb/explorer/FileType;->FOLDER:Lcom/venter/hopweb/explorer/FileType;

    goto :goto_19

    .line 35
    :cond_e
    invoke-direct {p0, p1}, Lcom/venter/hopweb/explorer/ExplorerFileModel$Companion;->isFileImage(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_17

    sget-object v0, Lcom/venter/hopweb/explorer/FileType;->IMAGE:Lcom/venter/hopweb/explorer/FileType;

    goto :goto_19

    .line 36
    :cond_17
    sget-object v0, Lcom/venter/hopweb/explorer/FileType;->TEXT:Lcom/venter/hopweb/explorer/FileType;

    .line 38
    :goto_19
    new-instance v1, Lcom/venter/hopweb/explorer/ExplorerFileModel;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "file.name"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    const-string v3, "file.path"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v2, p1, v0}, Lcom/venter/hopweb/explorer/ExplorerFileModel;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/venter/hopweb/explorer/FileType;)V

    return-object v1
.end method

.method public final getTextFileType(Ljava/lang/String;)Ltextwarrior/common/Language$Type;
    .registers 3

    const-string v0, "path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    invoke-static {p1}, Lcom/venter/hopweb/EditorManager;->getMode(Ljava/lang/String;)Ltextwarrior/common/Language$Type;

    move-result-object p1

    const-string v0, "getMode(path)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method
