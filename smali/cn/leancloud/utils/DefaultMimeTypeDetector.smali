###### Class cn.leancloud.utils.DefaultMimeTypeDetector (cn.leancloud.utils.DefaultMimeTypeDetector)
.class public Lcn/leancloud/utils/DefaultMimeTypeDetector;
.super Ljava/lang/Object;
.source "DefaultMimeTypeDetector.java"

# interfaces
.implements Lcn/leancloud/utils/FileUtil$MimeTypeDetector;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 40
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p1, ""

    return-object p1

    .line 43
    :cond_9
    invoke-static {p1}, Lcn/leancloud/utils/MimeUtils;->guessMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getMimeTypeFromPath(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 33
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p1}, Ljava/nio/file/Files;->probeContentType(Ljava/nio/file/Path;)Ljava/lang/String;

    move-result-object p1
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    return-object p1

    :catch_e
    const-string p1, ""

    return-object p1
.end method

.method public getMimeTypeFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 9
    invoke-static {p1}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_36

    const/16 v0, 0x23

    .line 10
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_13

    .line 12
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_13
    const/16 v0, 0x3f

    .line 15
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-lez v0, :cond_1f

    .line 17
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_1f
    const/16 v0, 0x2f

    .line 20
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_2d

    add-int/lit8 v0, v0, 0x1

    .line 22
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 24
    :cond_2d
    invoke-static {p1}, Lcn/leancloud/utils/FileUtil;->getExtensionFromFilename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 25
    invoke-virtual {p0, p1}, Lcn/leancloud/utils/DefaultMimeTypeDetector;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_36
    const-string p1, ""

    return-object p1
.end method
