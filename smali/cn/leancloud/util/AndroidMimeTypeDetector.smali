###### Class cn.leancloud.util.AndroidMimeTypeDetector (cn.leancloud.util.AndroidMimeTypeDetector)
.class public Lcn/leancloud/util/AndroidMimeTypeDetector;
.super Ljava/lang/Object;
.source "AndroidMimeTypeDetector.java"

# interfaces
.implements Lcn/leancloud/utils/FileUtil$MimeTypeDetector;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 31
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 32
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_f
    const-string p1, ""

    return-object p1
.end method

.method public getMimeTypeFromPath(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 20
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1e

    .line 21
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    .line 22
    invoke-static {p1}, Lcn/leancloud/utils/FileUtil;->getExtensionFromFilename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 23
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1e

    .line 24
    invoke-virtual {p0, p1}, Lcn/leancloud/util/AndroidMimeTypeDetector;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1e
    const-string p1, ""

    return-object p1
.end method

.method public getMimeTypeFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 12
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 13
    invoke-static {p1}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 14
    invoke-virtual {p0, p1}, Lcn/leancloud/util/AndroidMimeTypeDetector;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_f
    const-string p1, ""

    return-object p1
.end method
