###### Class com.venter.filepicker.FileModel (com.venter.filepicker.FileModel)
.class public final Lcom/venter/filepicker/FileModel;
.super Ljava/lang/Object;
.source "FileModel.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/venter/filepicker/FileModel$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0018\u0000 \r2\u00020\u0001:\u0001\rB\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0002\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/venter/filepicker/FileModel;",
        "",
        "name",
        "",
        "path",
        "type",
        "Lcom/venter/filepicker/FileType;",
        "(Ljava/lang/String;Ljava/lang/String;Lcom/venter/filepicker/FileType;)V",
        "getName",
        "()Ljava/lang/String;",
        "getPath",
        "getType",
        "()Lcom/venter/filepicker/FileType;",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/venter/filepicker/FileModel$Companion;


# instance fields
.field private final name:Ljava/lang/String;

.field private final path:Ljava/lang/String;

.field private final type:Lcom/venter/filepicker/FileType;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/venter/filepicker/FileModel$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/venter/filepicker/FileModel$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/venter/filepicker/FileModel;->Companion:Lcom/venter/filepicker/FileModel$Companion;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/venter/filepicker/FileType;)V
    .registers 5

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "path"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v0, "type"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/venter/filepicker/FileModel;->name:Ljava/lang/String;

    .line 14
    iput-object p2, p0, Lcom/venter/filepicker/FileModel;->path:Ljava/lang/String;

    .line 15
    iput-object p3, p0, Lcom/venter/filepicker/FileModel;->type:Lcom/venter/filepicker/FileType;

    return-void
.end method


# virtual methods
.method public final getName()Ljava/lang/String;
    .registers 2

    .line 13
    iget-object v0, p0, Lcom/venter/filepicker/FileModel;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getPath()Ljava/lang/String;
    .registers 2

    .line 14
    iget-object v0, p0, Lcom/venter/filepicker/FileModel;->path:Ljava/lang/String;

    return-object v0
.end method

.method public final getType()Lcom/venter/filepicker/FileType;
    .registers 2

    .line 15
    iget-object v0, p0, Lcom/venter/filepicker/FileModel;->type:Lcom/venter/filepicker/FileType;

    return-object v0
.end method

###### Class com.venter.filepicker.FileModel.Companion (com.venter.filepicker.FileModel$Companion)
.class public final Lcom/venter/filepicker/FileModel$Companion;
.super Ljava/lang/Object;
.source "FileModel.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/venter/filepicker/FileModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFileModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FileModel.kt\ncom/venter/filepicker/FileModel$Companion\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,38:1\n1855#2,2:39\n*S KotlinDebug\n*F\n+ 1 FileModel.kt\ncom/venter/filepicker/FileModel$Companion\n*L\n22#1:39,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\u0007\u001a\u00020\u00082\u0006\u0010\u0005\u001a\u00020\u0006\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/venter/filepicker/FileModel$Companion;",
        "",
        "()V",
        "getFileModel",
        "Lcom/venter/filepicker/FileModel;",
        "file",
        "Ljava/io/File;",
        "isFileImage",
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


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/venter/filepicker/FileModel$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getFileModel(Ljava/io/File;)Lcom/venter/filepicker/FileModel;
    .registers 6

    const-string v0, "file"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_e

    sget-object v0, Lcom/venter/filepicker/FileType;->FOLDER:Lcom/venter/filepicker/FileType;

    goto :goto_19

    .line 32
    :cond_e
    invoke-virtual {p0, p1}, Lcom/venter/filepicker/FileModel$Companion;->isFileImage(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_17

    sget-object v0, Lcom/venter/filepicker/FileType;->IMAGE:Lcom/venter/filepicker/FileType;

    goto :goto_19

    .line 33
    :cond_17
    sget-object v0, Lcom/venter/filepicker/FileType;->FILE:Lcom/venter/filepicker/FileType;

    .line 35
    :goto_19
    new-instance v1, Lcom/venter/filepicker/FileModel;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "file.name"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    const-string v3, "file.path"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v2, p1, v0}, Lcom/venter/filepicker/FileModel;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/venter/filepicker/FileType;)V

    return-object v1
.end method

.method public final isFileImage(Ljava/io/File;)Z
    .registers 10

    const-string v0, "file"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, ".png"

    const-string v2, ".jpg"

    const-string v3, ".jpeg"

    const-string v4, ".gif"

    const-string v5, "bmp"

    const-string/jumbo v6, "webp"

    const-string v7, ".ico"

    .line 21
    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 22
    check-cast v0, Ljava/lang/Iterable;

    .line 39
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_22
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 23
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "file.path"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "this as java.lang.String).toLowerCase(Locale.ROOT)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v3, v1, v2, v4, v5}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const/4 p1, 0x1

    return p1

    :cond_4e
    return v2
.end method
