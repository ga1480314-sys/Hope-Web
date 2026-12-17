###### Class com.venter.venterweaver.Weaver (com.venter.venterweaver.Weaver)
.class public final Lcom/venter/venterweaver/Weaver;
.super Ljava/lang/Object;
.source "Weaver.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWeaver.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Weaver.kt\ncom/venter/venterweaver/Weaver\n+ 2 Strings.kt\nkotlin/text/StringsKt__StringsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 5 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n*L\n1#1,543:1\n107#2:544\n79#2,22:545\n1#3:567\n13586#4,2:568\n37#5,2:570\n*S KotlinDebug\n*F\n+ 1 Weaver.kt\ncom/venter/venterweaver/Weaver\n*L\n88#1:544\n88#1:545,22\n509#1:568,2\n56#1:570,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000^\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\r\n\u0002\u0010\u0011\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0010\u0018\u00002\u00020\u0001Be\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0007\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u0006\u0010\u000b\u001a\u00020\u000c\u0012\u0006\u0010\r\u001a\u00020\u000e\u0012\u0006\u0010\u000f\u001a\u00020\u0007\u0012\u0006\u0010\u0010\u001a\u00020\u0011\u0012\u0006\u0010\u0012\u001a\u00020\u000e\u0012\u0006\u0010\u0013\u001a\u00020\u000e\u0012\u0006\u0010\u0014\u001a\u00020\u000e\u00a2\u0006\u0002\u0010\u0015J\u0006\u0010\u0016\u001a\u00020\u0017J\u0012\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0002J$\u0010\u001c\u001a\u00020\u00172\u0006\u0010\u001d\u001a\u00020\u00032\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u00192\u0008\u0010\u001f\u001a\u0004\u0018\u00010\u0019H\u0002J\u0018\u0010\u001e\u001a\u00020\u00172\u0006\u0010 \u001a\u00020\u00072\u0006\u0010!\u001a\u00020\u0007H\u0002J\u0010\u0010\"\u001a\u00020\u000e2\u0006\u0010#\u001a\u00020\u0019H\u0002J\u0010\u0010$\u001a\u00020\u00192\u0006\u0010%\u001a\u00020\u0007H\u0002J\u0012\u0010&\u001a\u00020\u00192\u0008\u0010%\u001a\u0004\u0018\u00010\u0007H\u0002J\u001f\u0010\'\u001a\u00020\u00192\u0010\u0010(\u001a\u000c\u0012\u0006\u0012\u0004\u0018\u00010\u0019\u0018\u00010)H\u0002\u00a2\u0006\u0002\u0010*J\u0018\u0010+\u001a\u00020\u00172\u0006\u0010,\u001a\u00020-2\u0008\u0010.\u001a\u0004\u0018\u00010\u0007JH\u0010/\u001a\u00020\u00172\u0006\u00100\u001a\u00020\u00072\u0006\u00101\u001a\u00020\u00072\u0006\u00102\u001a\u00020\u00072\u0006\u00103\u001a\u00020\u00072\u0006\u00104\u001a\u00020\u00192\u0006\u00105\u001a\u00020\u00192\u0006\u00106\u001a\u00020\u00192\u0006\u00107\u001a\u00020\u0011H\u0002J\u001a\u00108\u001a\u00020\u000e2\u0008\u00109\u001a\u0004\u0018\u00010\u00072\u0006\u0010:\u001a\u00020\u0007H\u0002J\u001a\u0010;\u001a\u00020\u00172\u0006\u0010<\u001a\u00020\u00192\u0008\u0010%\u001a\u0004\u0018\u00010\u0007H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006="
    }
    d2 = {
        "Lcom/venter/venterweaver/Weaver;",
        "",
        "context",
        "Landroid/content/Context;",
        "appInfModel",
        "Lcom/venter/venterweaver/AppInfModel;",
        "configFile",
        "Ljava/io/File;",
        "projectFolder",
        "errorRun",
        "Lcom/venter/venterweaver/ErrorListener;",
        "finishRun",
        "Lcom/venter/venterweaver/FinishListener;",
        "withPHPEnv",
        "",
        "splashFile",
        "screenRotationMethod",
        "",
        "isAllowCamera",
        "isAllowMicrophone",
        "isFullscreen",
        "(Landroid/content/Context;Lcom/venter/venterweaver/AppInfModel;Ljava/io/File;Ljava/io/File;Lcom/venter/venterweaver/ErrorListener;Lcom/venter/venterweaver/FinishListener;ZLjava/io/File;IZZZ)V",
        "buildAPK",
        "",
        "bytesToHexString",
        "",
        "src",
        "",
        "copyDataToSD",
        "c",
        "copyFile",
        "strOutFileName",
        "fromFile",
        "toFile",
        "delete",
        "fileName",
        "getFileMD5",
        "file",
        "read",
        "runCommand",
        "cmds",
        "",
        "([Ljava/lang/String;)Ljava/lang/String;",
        "saveBitmapAsPng",
        "bmp",
        "Landroid/graphics/Bitmap;",
        "f",
        "signApk",
        "originApkFile",
        "alignedApkFile",
        "signedApkFile",
        "keystoreFile",
        "keyAlias",
        "keyPassword",
        "storePassword",
        "minSdkVersion",
        "unZipFileDir",
        "zipFile",
        "folderFile",
        "write",
        "text",
        "VenterWeaver_release"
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
.field private final appInfModel:Lcom/venter/venterweaver/AppInfModel;

.field private final configFile:Ljava/io/File;

.field private final context:Landroid/content/Context;

.field private final errorRun:Lcom/venter/venterweaver/ErrorListener;

.field private final finishRun:Lcom/venter/venterweaver/FinishListener;

.field private final isAllowCamera:Z

.field private final isAllowMicrophone:Z

.field private final isFullscreen:Z

.field private final projectFolder:Ljava/io/File;

.field private final screenRotationMethod:I

.field private final splashFile:Ljava/io/File;

.field private final withPHPEnv:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/venter/venterweaver/AppInfModel;Ljava/io/File;Ljava/io/File;Lcom/venter/venterweaver/ErrorListener;Lcom/venter/venterweaver/FinishListener;ZLjava/io/File;IZZZ)V
    .registers 14

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appInfModel"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "configFile"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "projectFolder"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "errorRun"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "finishRun"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "splashFile"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/venter/venterweaver/Weaver;->appInfModel:Lcom/venter/venterweaver/AppInfModel;

    .line 33
    iput-object p3, p0, Lcom/venter/venterweaver/Weaver;->configFile:Ljava/io/File;

    iput-object p4, p0, Lcom/venter/venterweaver/Weaver;->projectFolder:Ljava/io/File;

    .line 34
    iput-object p5, p0, Lcom/venter/venterweaver/Weaver;->errorRun:Lcom/venter/venterweaver/ErrorListener;

    iput-object p6, p0, Lcom/venter/venterweaver/Weaver;->finishRun:Lcom/venter/venterweaver/FinishListener;

    .line 35
    iput-boolean p7, p0, Lcom/venter/venterweaver/Weaver;->withPHPEnv:Z

    .line 36
    iput-object p8, p0, Lcom/venter/venterweaver/Weaver;->splashFile:Ljava/io/File;

    .line 37
    iput p9, p0, Lcom/venter/venterweaver/Weaver;->screenRotationMethod:I

    .line 38
    iput-boolean p10, p0, Lcom/venter/venterweaver/Weaver;->isAllowCamera:Z

    .line 39
    iput-boolean p11, p0, Lcom/venter/venterweaver/Weaver;->isAllowMicrophone:Z

    .line 40
    iput-boolean p12, p0, Lcom/venter/venterweaver/Weaver;->isFullscreen:Z

    return-void
.end method

.method private final bytesToHexString([B)Ljava/lang/String;
    .registers 9

    .line 507
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_26

    .line 568
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_c
    if-ge v3, v1, :cond_26

    aget-byte v4, p1, v3

    and-int/lit16 v4, v4, 0xff

    .line 511
    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    .line 512
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_20

    .line 513
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 515
    :cond_20
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 517
    :cond_26
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "result.toString()"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final copyDataToSD(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 42
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/io/OutputStream;

    .line 43
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    const-string p2, "c.assets.open(copyFile!!)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p2, 0x400

    new-array p2, p2, [B

    .line 45
    invoke-virtual {p1, p2}, Ljava/io/InputStream;->read([B)I

    move-result p3

    :goto_1f
    if-lez p3, :cond_2a

    const/4 v1, 0x0

    .line 47
    invoke-virtual {v0, p2, v1, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 48
    invoke-virtual {p1, p2}, Ljava/io/InputStream;->read([B)I

    move-result p3

    goto :goto_1f

    .line 50
    :cond_2a
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 51
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 52
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method private final copyFile(Ljava/io/File;Ljava/io/File;)V
    .registers 5

    .line 174
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    const-string v0, "fromFile.path"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    const-string v0, "toFile.path"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/venter/venterweaver/Weaver;->copyFile$copySdcardFile(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4b

    .line 175
    :cond_1c
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/venter/venterweaver/Weaver;->copyFile$copyDir(Ljava/lang/String;Ljava/lang/String;)V

    :goto_4b
    return-void
.end method

.method private static final copyFile$copyDir(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 152
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 153
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_c

    return-void

    .line 156
    :cond_c
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 158
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 160
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_21

    .line 161
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 163
    :cond_21
    array-length v0, p0

    const/4 v1, 0x0

    :goto_23
    if-ge v1, v0, :cond_8d

    .line 164
    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_65

    .line 166
    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aget-object v4, p0, v1

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/venter/venterweaver/Weaver;->copyFile$copyDir(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8a

    .line 169
    :cond_65
    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "currentFiles[i].path"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    aget-object v3, p0, v1

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/venter/venterweaver/Weaver;->copyFile$copySdcardFile(Ljava/lang/String;Ljava/lang/String;)V

    :goto_8a
    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    :cond_8d
    return-void
.end method

.method private static final copyFile$copySdcardFile(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 140
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/io/InputStream;

    .line 141
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/io/OutputStream;

    const/16 p1, 0x400

    new-array p1, p1, [B

    .line 144
    :goto_12
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_1d

    const/4 v2, 0x0

    .line 145
    invoke-virtual {p0, p1, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_12

    .line 147
    :cond_1d
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 148
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method private final delete(Ljava/lang/String;)Z
    .registers 4

    .line 214
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 215
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_d

    const/4 p1, 0x0

    goto :goto_1c

    .line 218
    :cond_d
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-static {p1}, Lcom/venter/venterweaver/Weaver;->delete$deleteFile(Ljava/lang/String;)Z

    move-result p1

    goto :goto_1c

    :cond_18
    invoke-static {p1}, Lcom/venter/venterweaver/Weaver;->delete$deleteDirectory(Ljava/lang/String;)Z

    move-result p1

    :goto_1c
    return p1
.end method

.method private static final delete$deleteDirectory(Ljava/lang/String;)Z
    .registers 7

    .line 189
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v1, "separator"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {p0, v0, v3, v1, v2}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 190
    :cond_23
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 191
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_7f

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_35

    goto :goto_7f

    .line 195
    :cond_35
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 196
    array-length v1, p0

    const/4 v2, 0x1

    move v4, v3

    :goto_3f
    if-ge v4, v1, :cond_77

    .line 197
    aget-object v5, p0, v4

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_5b

    .line 198
    aget-object v2, p0, v4

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const-string v5, "files[i].absolutePath"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/venter/venterweaver/Weaver;->delete$deleteFile(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_74

    goto :goto_77

    .line 200
    :cond_5b
    aget-object v5, p0, v4

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_74

    .line 202
    aget-object v2, p0, v4

    .line 203
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const-string v5, "files[i]\n                            .absolutePath"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 201
    invoke-static {v2}, Lcom/venter/venterweaver/Weaver;->delete$deleteDirectory(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_77

    :cond_74
    add-int/lit8 v4, v4, 0x1

    goto :goto_3f

    :cond_77
    :goto_77
    if-nez v2, :cond_7a

    return v3

    .line 211
    :cond_7a
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result p0

    return p0

    :cond_7f
    :goto_7f
    return v3
.end method

.method private static final delete$deleteFile(Ljava/lang/String;)Z
    .registers 2

    .line 180
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 181
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_16

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_16

    .line 182
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result p0

    goto :goto_17

    :cond_16
    const/4 p0, 0x0

    :goto_17
    return p0
.end method

.method private final getFileMD5(Ljava/io/File;)Ljava/lang/String;
    .registers 7

    const/16 v0, 0x400

    new-array v0, v0, [B

    const/4 v1, 0x0

    :try_start_5
    const-string v2, "MD5"

    .line 493
    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    .line 494
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_10} :catch_31
    .catchall {:try_start_5 .. :try_end_10} :catchall_2f

    .line 495
    :goto_10
    :try_start_10
    invoke-virtual {v3, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result p1

    const/4 v4, -0x1

    if-eq p1, v4, :cond_1c

    const/4 v4, 0x0

    .line 496
    invoke-virtual {v2, v0, v4, p1}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_1b} :catch_2d
    .catchall {:try_start_10 .. :try_end_1b} :catchall_2a

    goto :goto_10

    .line 501
    :cond_1c
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    if-eqz v2, :cond_25

    .line 503
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    :cond_25
    invoke-direct {p0, v1}, Lcom/venter/venterweaver/Weaver;->bytesToHexString([B)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :catchall_2a
    move-exception p1

    move-object v1, v3

    goto :goto_39

    :catch_2d
    move-object v1, v3

    goto :goto_31

    :catchall_2f
    move-exception p1

    goto :goto_39

    :catch_31
    :goto_31
    :try_start_31
    const-string p1, "CANNOTCALCULATE"
    :try_end_33
    .catchall {:try_start_31 .. :try_end_33} :catchall_2f

    if-eqz v1, :cond_38

    .line 501
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    :cond_38
    return-object p1

    :goto_39
    if-eqz v1, :cond_3e

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    :cond_3e
    throw p1
.end method

.method private final read(Ljava/io/File;)Ljava/lang/String;
    .registers 6

    .line 223
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, p1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    check-cast v1, Ljava/io/Reader;

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 224
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    .line 226
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    :goto_16
    if-eqz p1, :cond_29

    if-lez v2, :cond_1f

    const-string v3, "\n"

    .line 228
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    :cond_1f
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    .line 231
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    goto :goto_16

    .line 233
    :cond_29
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 234
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "sb.toString()"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final runCommand([Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 246
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    .line 247
    invoke-virtual {v0, p1}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p1

    .line 248
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    .line 250
    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 251
    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 252
    new-instance v0, Ljava/io/BufferedReader;

    check-cast v1, Ljava/io/Reader;

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 253
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    move-object v3, v2

    :goto_22
    const-string v4, "\n"

    if-eqz v1, :cond_40

    .line 255
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 256
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    goto :goto_22

    .line 258
    :cond_40
    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47

    return-object v3

    .line 259
    :cond_47
    invoke-virtual {p1}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object p1

    .line 260
    new-instance v0, Ljava/io/InputStreamReader;

    invoke-direct {v0, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 261
    new-instance p1, Ljava/io/BufferedReader;

    check-cast v0, Ljava/io/Reader;

    invoke-direct {p1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 262
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    :goto_5b
    if-eqz v0, :cond_77

    .line 264
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 265
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    goto :goto_5b

    .line 267
    :cond_77
    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8c

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Error: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_8c
    return-object v3
.end method

.method private final signApk(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 12

    .line 523
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    invoke-static {p1, v0, v1, v2}, Lio/github/muntashirakon/zipalign/ZipAlign;->doZipAlign(Ljava/lang/String;Ljava/lang/String;IZ)Z

    .line 525
    new-instance p1, Lorg/bouncycastle/jce/provider/BouncyCastleProvider;

    invoke-direct {p1}, Lorg/bouncycastle/jce/provider/BouncyCastleProvider;-><init>()V

    check-cast p1, Ljava/security/Provider;

    invoke-static {p1}, Ljava/security/Security;->addProvider(Ljava/security/Provider;)I

    .line 526
    new-instance p1, Lorg/bouncycastle/jce/provider/BouncyCastleProvider;

    invoke-direct {p1}, Lorg/bouncycastle/jce/provider/BouncyCastleProvider;-><init>()V

    check-cast p1, Ljava/security/Provider;

    const-string v0, "PKCS12"

    invoke-static {v0, p1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;Ljava/security/Provider;)Ljava/security/KeyStore;

    move-result-object p1

    .line 528
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 529
    move-object p4, v0

    check-cast p4, Ljava/io/InputStream;

    invoke-virtual {p7}, Ljava/lang/String;->toCharArray()[C

    move-result-object p7

    const-string v1, "this as java.lang.String).toCharArray()"

    invoke-static {p7, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p4, p7}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V

    .line 530
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 531
    invoke-virtual {p6}, Ljava/lang/String;->toCharArray()[C

    move-result-object p4

    invoke-static {p4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p5, p4}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object p4

    const-string p6, "null cannot be cast to non-null type java.security.PrivateKey"

    invoke-static {p4, p6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p4, Ljava/security/PrivateKey;

    .line 532
    invoke-virtual {p1, p5}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object p1

    const-string p6, "null cannot be cast to non-null type java.security.cert.X509Certificate"

    invoke-static {p1, p6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/security/cert/X509Certificate;

    .line 534
    new-instance p6, Lcom/android/apksig/ApkSigner$Builder;

    new-instance p7, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p7, p5, p4, p1}, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;-><init>(Ljava/lang/String;Ljava/security/PrivateKey;Ljava/util/List;)V

    invoke-virtual {p7}, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->build()Lcom/android/apksig/ApkSigner$SignerConfig;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p6, p1}, Lcom/android/apksig/ApkSigner$Builder;-><init>(Ljava/util/List;)V

    .line 535
    invoke-virtual {p6, p2}, Lcom/android/apksig/ApkSigner$Builder;->setInputApk(Ljava/io/File;)Lcom/android/apksig/ApkSigner$Builder;

    move-result-object p1

    .line 536
    invoke-virtual {p1, p8}, Lcom/android/apksig/ApkSigner$Builder;->setMinSdkVersion(I)Lcom/android/apksig/ApkSigner$Builder;

    move-result-object p1

    .line 537
    invoke-virtual {p1, p3}, Lcom/android/apksig/ApkSigner$Builder;->setOutputApk(Ljava/io/File;)Lcom/android/apksig/ApkSigner$Builder;

    move-result-object p1

    .line 538
    invoke-virtual {p1}, Lcom/android/apksig/ApkSigner$Builder;->build()Lcom/android/apksig/ApkSigner;

    move-result-object p1

    .line 540
    invoke-virtual {p1}, Lcom/android/apksig/ApkSigner;->sign()V

    return-void
.end method

.method private final unZipFileDir(Ljava/io/File;Ljava/io/File;)Z
    .registers 15

    const/4 v0, 0x0

    .line 76
    :try_start_1
    new-instance v1, Lorg/apache/tools/zip/ZipFile;

    const-string v2, "UTF-8"

    invoke-direct {v1, p1, v2}, Lorg/apache/tools/zip/ZipFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_8} :catch_ee

    .line 81
    invoke-virtual {v1}, Lorg/apache/tools/zip/ZipFile;->getEntries()Ljava/util/Enumeration;

    move-result-object p1

    const-string/jumbo v2, "zfile!!.getEntries()"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v2, 0x400

    new-array v3, v2, [B

    .line 84
    :goto_16
    invoke-interface {p1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_e5

    .line 85
    invoke-interface {p1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    const-string v6, "null cannot be cast to non-null type org.apache.tools.zip.ZipEntry"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lorg/apache/tools/zip/ZipEntry;

    .line 86
    invoke-virtual {v4}, Lorg/apache/tools/zip/ZipEntry;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_8e

    .line 87
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Lorg/apache/tools/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 544
    move-object v6, v4

    check-cast v6, Ljava/lang/CharSequence;

    .line 546
    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v7

    sub-int/2addr v7, v5

    move v8, v0

    move v9, v8

    :goto_57
    if-gt v8, v7, :cond_7c

    if-nez v9, :cond_5d

    move v10, v8

    goto :goto_5e

    :cond_5d
    move v10, v7

    .line 551
    :goto_5e
    invoke-interface {v6, v10}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v10

    const/16 v11, 0x20

    .line 88
    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v10

    if-gtz v10, :cond_6c

    move v10, v5

    goto :goto_6d

    :cond_6c
    move v10, v0

    :goto_6d
    if-nez v9, :cond_76

    if-nez v10, :cond_73

    move v9, v5

    goto :goto_57

    :cond_73
    add-int/lit8 v8, v8, 0x1

    goto :goto_57

    :cond_76
    if-nez v10, :cond_79

    goto :goto_7c

    :cond_79
    add-int/lit8 v7, v7, -0x1

    goto :goto_57

    :cond_7c
    :goto_7c
    add-int/lit8 v7, v7, 0x1

    .line 566
    invoke-interface {v6, v8, v7}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v5

    .line 544
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 89
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 90
    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    goto :goto_16

    .line 96
    :cond_8e
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Lorg/apache/tools/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v7, "ze.name"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v6}, Lcom/venter/venterweaver/Weaver;->unZipFileDir$getRealFileName(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    .line 98
    :try_start_a0
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_a5
    .catch Ljava/io/FileNotFoundException; {:try_start_a0 .. :try_end_a5} :catch_e0

    .line 103
    new-instance v5, Ljava/io/BufferedOutputStream;

    check-cast v6, Ljava/io/OutputStream;

    invoke-direct {v5, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    check-cast v5, Ljava/io/OutputStream;

    .line 106
    :try_start_ae
    new-instance v6, Ljava/io/BufferedInputStream;

    invoke-virtual {v1, v4}, Lorg/apache/tools/zip/ZipFile;->getInputStream(Lorg/apache/tools/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v6, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v6, Ljava/io/InputStream;
    :try_end_b9
    .catch Ljava/io/IOException; {:try_start_ae .. :try_end_b9} :catch_db

    .line 113
    :goto_b9
    :try_start_b9
    invoke-virtual {v6, v3, v0, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    const/4 v7, -0x1

    if-eq v4, v7, :cond_c7

    .line 114
    move-object v7, v5

    check-cast v7, Ljava/io/BufferedOutputStream;

    invoke-virtual {v7, v3, v0, v4}, Ljava/io/BufferedOutputStream;->write([BII)V
    :try_end_c6
    .catch Ljava/io/IOException; {:try_start_b9 .. :try_end_c6} :catch_d6

    goto :goto_b9

    .line 121
    :cond_c7
    :try_start_c7
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 122
    check-cast v5, Ljava/io/BufferedOutputStream;

    invoke-virtual {v5}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_cf
    .catch Ljava/io/IOException; {:try_start_c7 .. :try_end_cf} :catch_d1

    goto/16 :goto_16

    :catch_d1
    move-exception p1

    .line 124
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    return v0

    :catch_d6
    move-exception p1

    .line 117
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    return v0

    :catch_db
    move-exception p1

    .line 108
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    return v0

    :catch_e0
    move-exception p1

    .line 100
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    return v0

    .line 129
    :cond_e5
    :try_start_e5
    invoke-virtual {v1}, Lorg/apache/tools/zip/ZipFile;->close()V
    :try_end_e8
    .catch Ljava/io/IOException; {:try_start_e5 .. :try_end_e8} :catch_e9

    return v5

    :catch_e9
    move-exception p1

    .line 131
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    return v0

    :catch_ee
    move-exception p1

    .line 78
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    return v0
.end method

.method private static final unZipFileDir$getRealFileName(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .registers 8

    .line 56
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "/"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x6

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/String;

    .line 571
    invoke-interface {v0, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    .line 56
    check-cast v0, [Ljava/lang/String;

    .line 57
    new-instance v2, Ljava/io/File;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 59
    array-length p0, v0

    const/4 v3, 0x1

    if-le p0, v3, :cond_4a

    .line 60
    array-length p0, v0

    sub-int/2addr p0, v3

    :goto_2a
    if-ge v1, p0, :cond_37

    .line 61
    aget-object p1, v0, v1

    .line 62
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    move-object v2, v4

    goto :goto_2a

    .line 64
    :cond_37
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_40

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 65
    :cond_40
    array-length p0, v0

    sub-int/2addr p0, v3

    aget-object p0, v0, p0

    .line 66
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 69
    :cond_4a
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0
.end method

.method private final write(Ljava/lang/String;Ljava/io/File;)V
    .registers 6

    .line 238
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 239
    new-instance p2, Ljava/io/BufferedOutputStream;

    check-cast v0, Ljava/io/OutputStream;

    invoke-direct {p2, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 240
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v1, "this as java.lang.String).getBytes(charset)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    array-length p1, p1

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1, p1}, Ljava/io/BufferedOutputStream;->write([BII)V

    .line 241
    invoke-virtual {p2}, Ljava/io/BufferedOutputStream;->flush()V

    .line 242
    invoke-virtual {p2}, Ljava/io/BufferedOutputStream;->close()V

    return-void
.end method


# virtual methods
.method public final buildAPK()V
    .registers 42

    move-object/from16 v10, p0

    const-string v11, "keystoreFile.path"

    const-string v12, "apkResultAligned.path"

    const-string v13, "apkResultUnsigned.path"

    .line 273
    new-instance v14, Ljava/io/File;

    iget-object v0, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "apk_origin"

    invoke-direct {v14, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 274
    new-instance v15, Ljava/io/File;

    iget-object v0, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "apk_com"

    invoke-direct {v15, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 276
    invoke-virtual {v15}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v9, "apkComFolder.path"

    invoke-static {v0, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v0}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    .line 277
    invoke-virtual {v14}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v8, "apkOriginFolder.path"

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v0}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    .line 279
    iget-object v0, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/apk_com.zip"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "apk_com.zip"

    invoke-direct {v10, v0, v3, v1}, Lcom/venter/venterweaver/Weaver;->copyDataToSD(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    invoke-virtual {v15}, Ljava/io/File;->mkdirs()Z

    .line 281
    invoke-virtual {v14}, Ljava/io/File;->mkdirs()Z

    .line 282
    new-instance v0, Ljava/io/File;

    iget-object v1, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v10, v0, v15}, Lcom/venter/venterweaver/Weaver;->unZipFileDir(Ljava/io/File;Ljava/io/File;)Z

    .line 285
    new-instance v0, Ljava/io/File;

    iget-object v1, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v2, "libaapt.so"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    new-instance v0, Ljava/io/File;

    iget-object v1, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v2, "libaapt2.so"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 287
    new-instance v1, Ljava/io/File;

    iget-object v2, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/apk_com/res/values"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "strings.xml"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    new-instance v2, Ljava/io/File;

    iget-object v3, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/apk_com/res/drawable"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ic_launcher.png"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    new-instance v3, Ljava/io/File;

    iget-object v4, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/apk_com"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "AndroidManifest.xml"

    invoke-direct {v3, v4, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 290
    new-instance v4, Ljava/io/File;

    iget-object v6, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "AndroidManifest_php.xml"

    invoke-direct {v4, v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    iget-boolean v6, v10, Lcom/venter/venterweaver/Weaver;->withPHPEnv:Z

    if-eqz v6, :cond_149

    .line 294
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 295
    invoke-virtual {v4, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 296
    new-instance v4, Ljava/io/File;

    iget-object v6, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    const-string v7, "lib.zip"

    invoke-direct {v4, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_14a

    :cond_149
    const/4 v4, 0x0

    .line 299
    :goto_14a
    new-instance v6, Ljava/io/File;

    iget-object v7, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    move-object/from16 v16, v8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "android.jar"

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    new-instance v7, Ljava/io/File;

    iget-object v8, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v17, v9

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "res"

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    new-instance v8, Ljava/io/File;

    iget-object v9, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v9

    invoke-virtual {v9}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v18, v11

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v11, "compiled.zip"

    invoke-direct {v8, v9, v11}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 302
    new-instance v9, Ljava/io/File;

    iget-object v11, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v11

    invoke-virtual {v11}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v19, v12

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "classes.dex"

    invoke-direct {v9, v11, v12}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    new-instance v11, Ljava/io/File;

    move-object/from16 v20, v13

    iget-object v13, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v13}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v13

    invoke-virtual {v13}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v21, v15

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v15, "classes2.dex"

    invoke-direct {v11, v13, v15}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    new-instance v13, Ljava/io/File;

    move-object/from16 v22, v4

    iget-object v4, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v23, v11

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "tools"

    invoke-direct {v13, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    new-instance v4, Ljava/io/File;

    iget-object v5, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    const-string v11, "app.apk"

    invoke-direct {v4, v5, v11}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 306
    new-instance v11, Ljava/io/File;

    iget-object v5, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v5

    move-object/from16 v24, v13

    iget-object v13, v10, Lcom/venter/venterweaver/Weaver;->appInfModel:Lcom/venter/venterweaver/AppInfModel;

    invoke-virtual {v13}, Lcom/venter/venterweaver/AppInfModel;->getAppName()Ljava/lang/String;

    move-result-object v13

    move-object/from16 v25, v15

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v15, "_unsigned.apk"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v5, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 307
    new-instance v13, Ljava/io/File;

    iget-object v5, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v5

    iget-object v15, v10, Lcom/venter/venterweaver/Weaver;->appInfModel:Lcom/venter/venterweaver/AppInfModel;

    invoke-virtual {v15}, Lcom/venter/venterweaver/AppInfModel;->getAppName()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v26, v11

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v15, "_aligned.apk"

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v13, v5, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 308
    new-instance v11, Ljava/io/File;

    iget-object v5, v10, Lcom/venter/venterweaver/Weaver;->projectFolder:Ljava/io/File;

    iget-object v15, v10, Lcom/venter/venterweaver/Weaver;->appInfModel:Lcom/venter/venterweaver/AppInfModel;

    invoke-virtual {v15}, Lcom/venter/venterweaver/AppInfModel;->getAppName()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v27, v13

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v15, ".apk"

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v5, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 309
    new-instance v13, Ljava/io/File;

    iget-object v5, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v5

    const-string/jumbo v15, "venter_shell.jks"

    invoke-direct {v13, v5, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 311
    iget-object v5, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    move-object/from16 v28, v11

    invoke-virtual {v13}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v5, v15, v11}, Lcom/venter/venterweaver/Weaver;->copyDataToSD(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_2c9

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    .line 315
    :cond_2c9
    iget-object v5, v10, Lcom/venter/venterweaver/Weaver;->appInfModel:Lcom/venter/venterweaver/AppInfModel;

    invoke-virtual {v5}, Lcom/venter/venterweaver/AppInfModel;->getAppIconFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    const-string v11, "decodeFile(appInfModel.appIconFile.path)"

    invoke-static {v5, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10, v5, v2}, Lcom/venter/venterweaver/Weaver;->saveBitmapAsPng(Landroid/graphics/Bitmap;Ljava/io/File;)V

    .line 317
    invoke-direct {v10, v1}, Lcom/venter/venterweaver/Weaver;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v29

    const-string v30, "$appName$"

    .line 318
    iget-object v5, v10, Lcom/venter/venterweaver/Weaver;->appInfModel:Lcom/venter/venterweaver/AppInfModel;

    invoke-virtual {v5}, Lcom/venter/venterweaver/AppInfModel;->getAppName()Ljava/lang/String;

    move-result-object v31

    const/16 v32, 0x0

    const/16 v33, 0x4

    const/16 v34, 0x0

    invoke-static/range {v29 .. v34}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v10, v5, v1}, Lcom/venter/venterweaver/Weaver;->write(Ljava/lang/String;Ljava/io/File;)V

    .line 321
    invoke-direct {v10, v3}, Lcom/venter/venterweaver/Weaver;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v29

    const-string v30, "$packName$"

    .line 323
    iget-object v1, v10, Lcom/venter/venterweaver/Weaver;->appInfModel:Lcom/venter/venterweaver/AppInfModel;

    invoke-virtual {v1}, Lcom/venter/venterweaver/AppInfModel;->getPackageName()Ljava/lang/String;

    move-result-object v31

    invoke-static/range {v29 .. v34}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v35

    const-string v36, "$versionName$"

    .line 324
    iget-object v1, v10, Lcom/venter/venterweaver/Weaver;->appInfModel:Lcom/venter/venterweaver/AppInfModel;

    invoke-virtual {v1}, Lcom/venter/venterweaver/AppInfModel;->getVersionName()Ljava/lang/String;

    move-result-object v37

    const/16 v38, 0x0

    const/16 v39, 0x4

    const/16 v40, 0x0

    invoke-static/range {v35 .. v40}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v29

    const-string v30, "$versionCode$"

    .line 325
    iget-object v1, v10, Lcom/venter/venterweaver/Weaver;->appInfModel:Lcom/venter/venterweaver/AppInfModel;

    invoke-virtual {v1}, Lcom/venter/venterweaver/AppInfModel;->getVersionCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v31

    invoke-static/range {v29 .. v34}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v35

    const-string v36, "$appTheme$"

    .line 327
    iget-boolean v1, v10, Lcom/venter/venterweaver/Weaver;->isFullscreen:Z

    if-eqz v1, :cond_333

    const-string v1, "Theme.Fullscreen"

    goto :goto_335

    :cond_333
    const-string v1, "Theme.ShellApp"

    :goto_335
    move-object/from16 v37, v1

    const/16 v38, 0x0

    const/16 v39, 0x4

    const/16 v40, 0x0

    .line 326
    invoke-static/range {v35 .. v40}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v29

    const-string v30, "$screenRotation$"

    .line 332
    iget v1, v10, Lcom/venter/venterweaver/Weaver;->screenRotationMethod:I

    const-string v5, "unspecified"

    const/4 v11, 0x2

    const/4 v15, 0x1

    if-eqz v1, :cond_358

    if-eq v1, v15, :cond_353

    if-eq v1, v11, :cond_350

    goto :goto_358

    :cond_350
    const-string v1, "landscape"

    goto :goto_355

    :cond_353
    const-string v1, "portrait"

    :goto_355
    move-object/from16 v31, v1

    goto :goto_35a

    :cond_358
    :goto_358
    move-object/from16 v31, v5

    :goto_35a
    const/16 v32, 0x0

    const/16 v33, 0x4

    const/16 v34, 0x0

    .line 331
    invoke-static/range {v29 .. v34}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v35

    const-string v36, "$additionalPermissionDeclaration$"

    .line 340
    sget-object v1, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    .line 342
    iget-boolean v1, v10, Lcom/venter/venterweaver/Weaver;->isAllowCamera:Z

    if-eqz v1, :cond_36f

    const-string v1, "<uses-permission android:name=\"android.permission.CAMERA\" />\n<uses-feature android:name=\"android.hardware.camera\" android:required=\"false\" />\n<uses-feature android:name=\"android.hardware.camera.autofocus\" android:required=\"false\" />\n"

    goto :goto_371

    :cond_36f
    const-string v1, ""

    .line 344
    :goto_371
    iget-boolean v5, v10, Lcom/venter/venterweaver/Weaver;->isAllowMicrophone:Z

    if-eqz v5, :cond_37b

    const-string v5, "<uses-permission android:name=\"android.permission.RECORD_AUDIO\"/>\n<uses-feature android:name=\"android.hardware.microphone\" android:required=\"false\" />\n<uses-permission android:name=\"android.permission.MODIFY_AUDIO_SETTINGS\" />"

    .line 345
    invoke-virtual {v1, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_37b
    move-object/from16 v37, v1

    const/16 v38, 0x0

    const/16 v39, 0x4

    const/16 v40, 0x0

    .line 339
    invoke-static/range {v35 .. v40}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 322
    invoke-direct {v10, v1, v3}, Lcom/venter/venterweaver/Weaver;->write(Ljava/lang/String;Ljava/io/File;)V

    const/4 v1, 0x6

    new-array v5, v1, [Ljava/lang/String;

    .line 369
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v29

    const/16 v30, 0x0

    aput-object v29, v5, v30

    const-string v29, "compile"

    aput-object v29, v5, v15

    const-string v29, "--dir"

    aput-object v29, v5, v11

    .line 372
    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    const/16 v29, 0x3

    aput-object v7, v5, v29

    const/4 v7, 0x4

    const-string v31, "-o"

    aput-object v31, v5, v7

    .line 374
    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v32

    const/16 v33, 0x5

    aput-object v32, v5, v33

    .line 367
    invoke-direct {v10, v5}, Lcom/venter/venterweaver/Weaver;->runCommand([Ljava/lang/String;)Ljava/lang/String;

    const/16 v5, 0x9

    new-array v5, v5, [Ljava/lang/String;

    .line 380
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v30

    const-string v0, "link"

    aput-object v0, v5, v15

    .line 382
    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v11

    aput-object v31, v5, v29

    .line 384
    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v7

    const-string v0, "-I"

    aput-object v0, v5, v33

    .line 386
    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v5, v1

    const/4 v0, 0x7

    const-string v1, "--manifest"

    aput-object v1, v5, v0

    const/16 v0, 0x8

    .line 388
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v5, v0

    .line 378
    invoke-direct {v10, v5}, Lcom/venter/venterweaver/Weaver;->runCommand([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 392
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_3f9

    .line 394
    iget-object v1, v10, Lcom/venter/venterweaver/Weaver;->errorRun:Lcom/venter/venterweaver/ErrorListener;

    invoke-interface {v1, v0}, Lcom/venter/venterweaver/ErrorListener;->run(Ljava/lang/String;)V

    goto/16 :goto_5d2

    .line 398
    :cond_3f9
    invoke-direct {v10, v4, v14}, Lcom/venter/venterweaver/Weaver;->unZipFileDir(Ljava/io/File;Ljava/io/File;)Z

    .line 399
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 400
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v14, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v10, v9, v0}, Lcom/venter/venterweaver/Weaver;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 401
    new-instance v0, Ljava/io/File;

    move-object/from16 v1, v25

    invoke-direct {v0, v14, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v1, v23

    invoke-direct {v10, v1, v0}, Lcom/venter/venterweaver/Weaver;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 402
    new-instance v0, Ljava/io/File;

    const-string v1, "assets"

    invoke-direct {v0, v14, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 403
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 404
    new-instance v1, Ljava/io/File;

    const-string v3, "res.zip"

    invoke-direct {v1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 405
    new-instance v3, Ljava/io/File;

    const-string v4, "feature"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 406
    new-instance v4, Ljava/io/File;

    const-string v5, "app_icon.png"

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v10, v2, v4}, Lcom/venter/venterweaver/Weaver;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 407
    iget-object v2, v10, Lcom/venter/venterweaver/Weaver;->splashFile:Ljava/io/File;

    new-instance v4, Ljava/io/File;

    const-string v5, "splash_image"

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v10, v2, v4}, Lcom/venter/venterweaver/Weaver;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 409
    iget-boolean v2, v10, Lcom/venter/venterweaver/Weaver;->withPHPEnv:Z

    if-eqz v2, :cond_4a5

    if-nez v22, :cond_44e

    const-string v2, "phpLib"

    .line 411
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    goto :goto_450

    :cond_44e
    move-object/from16 v2, v22

    :goto_450
    new-instance v4, Ljava/io/File;

    invoke-virtual/range {v22 .. v22}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v10, v2, v4}, Lcom/venter/venterweaver/Weaver;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 413
    new-instance v2, Ljava/io/File;

    const-string v4, "php.ini"

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 414
    iget-object v5, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v10, v5, v4, v6}, Lcom/venter/venterweaver/Weaver;->copyDataToSD(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 415
    invoke-direct {v10, v2}, Lcom/venter/venterweaver/Weaver;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v31

    const-string v32, "$MEMORY$"

    const-string v33, "256"

    const/16 v34, 0x0

    const/16 v35, 0x4

    const/16 v36, 0x0

    .line 416
    invoke-static/range {v31 .. v36}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "$PRIVATE_FILES_PATH$"

    .line 417
    iget-object v6, v10, Lcom/venter/venterweaver/Weaver;->appInfModel:Lcom/venter/venterweaver/AppInfModel;

    invoke-virtual {v6}, Lcom/venter/venterweaver/AppInfModel;->getPackageName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "/data/data/"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/files"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x4

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 418
    invoke-direct {v10, v4, v2}, Lcom/venter/venterweaver/Weaver;->write(Ljava/lang/String;Ljava/io/File;)V

    .line 421
    :cond_4a5
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 423
    iget-object v4, v10, Lcom/venter/venterweaver/Weaver;->projectFolder:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length v5, v4

    move/from16 v6, v30

    :goto_4b6
    if-ge v6, v5, :cond_4f1

    aget-object v7, v4, v6

    .line 424
    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual/range {v28 .. v28}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4cb

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 425
    :cond_4cb
    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    iget-object v9, v10, Lcom/venter/venterweaver/Weaver;->configFile:Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4ee

    .line 427
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 428
    iget-object v7, v10, Lcom/venter/venterweaver/Weaver;->configFile:Ljava/io/File;

    new-instance v8, Ljava/io/File;

    iget-object v9, v10, Lcom/venter/venterweaver/Weaver;->configFile:Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v0, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v10, v7, v8}, Lcom/venter/venterweaver/Weaver;->copyFile(Ljava/io/File;Ljava/io/File;)V

    :cond_4ee
    add-int/lit8 v6, v6, 0x1

    goto :goto_4b6

    .line 432
    :cond_4f1
    iget-object v0, v10, Lcom/venter/venterweaver/Weaver;->projectFolder:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v4, Ljava/io/OutputStream;

    const/4 v5, 0x0

    invoke-static {v0, v4, v15, v2, v5}, Lcom/venter/venterweaver/ZipUtil;->toZip(Ljava/lang/String;Ljava/io/OutputStream;ZLjava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 435
    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z

    .line 436
    invoke-direct {v10, v1}, Lcom/venter/venterweaver/Weaver;->getFileMD5(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v0, v3}, Lcom/venter/venterweaver/Weaver;->write(Ljava/lang/String;Ljava/io/File;)V

    .line 438
    iget-boolean v0, v10, Lcom/venter/venterweaver/Weaver;->withPHPEnv:Z

    if-eqz v0, :cond_535

    .line 440
    new-instance v0, Ljava/io/File;

    const-string v1, "lib/arm64-v8a/libphp-8.2.8.so"

    move-object/from16 v2, v24

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 441
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_522

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 442
    :cond_522
    new-instance v1, Ljava/io/File;

    iget-object v3, v10, Lcom/venter/venterweaver/Weaver;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v4, "libphp-8.2.8.so"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 443
    invoke-direct {v10, v1, v0}, Lcom/venter/venterweaver/Weaver;->copyFile(Ljava/io/File;Ljava/io/File;)V

    goto :goto_537

    :cond_535
    move-object/from16 v2, v24

    .line 446
    :goto_537
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length v1, v0

    move/from16 v2, v30

    :goto_541
    if-ge v2, v1, :cond_559

    aget-object v3, v0, v2

    const-string v4, "f"

    .line 447
    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v14, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v10, v3, v4}, Lcom/venter/venterweaver/Weaver;->copyFile(Ljava/io/File;Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_541

    :cond_559
    new-array v0, v15, [Ljava/io/File;

    .line 450
    new-instance v1, Ljava/io/File;

    const-string v2, "resources.arsc"

    invoke-direct {v1, v14, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    aput-object v1, v0, v30

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->arrayListOf([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    .line 452
    invoke-virtual {v14}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/FileOutputStream;

    move-object/from16 v11, v26

    invoke-direct {v2, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v2, Ljava/io/OutputStream;

    const/4 v3, 0x0

    invoke-static {v1, v2, v15, v3, v0}, Lcom/venter/venterweaver/ZipUtil;->toZip(Ljava/lang/String;Ljava/io/OutputStream;ZLjava/util/ArrayList;Ljava/util/ArrayList;)V

    :try_start_579
    const-string/jumbo v6, "venter_shell"

    const-string/jumbo v7, "venter"

    const-string/jumbo v8, "venter"
    :try_end_582
    .catch Ljava/lang/Exception; {:try_start_579 .. :try_end_582} :catch_5e3
    .catchall {:try_start_579 .. :try_end_582} :catchall_5d7

    const/16 v9, 0x17

    move-object/from16 v1, p0

    move-object v2, v11

    move-object/from16 v3, v27

    move-object/from16 v4, v28

    move-object v5, v13

    move-object/from16 v12, v16

    move-object/from16 v15, v17

    .line 456
    :try_start_590
    invoke-direct/range {v1 .. v9}, Lcom/venter/venterweaver/Weaver;->signApk(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_593
    .catch Ljava/lang/Exception; {:try_start_590 .. :try_end_593} :catch_5d5
    .catchall {:try_start_590 .. :try_end_593} :catchall_5d3

    .line 465
    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v0}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    .line 466
    invoke-virtual {v14}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v0}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    .line 467
    invoke-virtual {v11}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, v20

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v0}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    .line 468
    invoke-virtual/range {v27 .. v27}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v2, v19

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v0}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    .line 469
    invoke-virtual {v13}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, v18

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v0}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    .line 472
    iget-object v0, v10, Lcom/venter/venterweaver/Weaver;->finishRun:Lcom/venter/venterweaver/FinishListener;

    move-object/from16 v1, v28

    invoke-interface {v0, v1}, Lcom/venter/venterweaver/FinishListener;->run(Ljava/io/File;)V

    :goto_5d2
    return-void

    :catchall_5d3
    move-exception v0

    goto :goto_5dc

    :catch_5d5
    move-exception v0

    goto :goto_5e8

    :catchall_5d7
    move-exception v0

    move-object/from16 v12, v16

    move-object/from16 v15, v17

    :goto_5dc
    move-object/from16 v3, v18

    move-object/from16 v2, v19

    move-object/from16 v1, v20

    goto :goto_632

    :catch_5e3
    move-exception v0

    move-object/from16 v12, v16

    move-object/from16 v15, v17

    :goto_5e8
    move-object/from16 v3, v18

    move-object/from16 v2, v19

    move-object/from16 v1, v20

    .line 461
    :try_start_5ee
    iget-object v4, v10, Lcom/venter/venterweaver/Weaver;->errorRun:Lcom/venter/venterweaver/ErrorListener;

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v0}, Lorg/apache/commons/lang3/exception/ExceptionUtils;->getStackTrace(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "getStackTrace(e)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v4, v0}, Lcom/venter/venterweaver/ErrorListener;->run(Ljava/lang/String;)V
    :try_end_5fe
    .catchall {:try_start_5ee .. :try_end_5fe} :catchall_631

    .line 465
    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v0}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    .line 466
    invoke-virtual {v14}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v0}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    .line 467
    invoke-virtual {v11}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v0}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    .line 468
    invoke-virtual/range {v27 .. v27}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v0}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    .line 469
    invoke-virtual {v13}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v0}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    return-void

    :catchall_631
    move-exception v0

    .line 465
    :goto_632
    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v4}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    .line 466
    invoke-virtual {v14}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v4}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    .line 467
    invoke-virtual {v11}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v4}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    .line 468
    invoke-virtual/range {v27 .. v27}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v1}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    .line 469
    invoke-virtual {v13}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v1}, Lcom/venter/venterweaver/Weaver;->delete(Ljava/lang/String;)Z

    throw v0
.end method

.method public final saveBitmapAsPng(Landroid/graphics/Bitmap;Ljava/io/File;)V
    .registers 6

    const-string v0, "bmp"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 478
    :try_start_5
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 479
    sget-object p2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    move-object v1, v0

    check-cast v1, Ljava/io/OutputStream;

    const/16 v2, 0x64

    invoke-virtual {p1, p2, v2, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 480
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 481
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_1a} :catch_1b

    goto :goto_1f

    :catch_1b
    move-exception p1

    .line 483
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_1f
    return-void
.end method
