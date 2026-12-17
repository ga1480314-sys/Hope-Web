###### Class cn.leancloud.utils.FileUtil (cn.leancloud.utils.FileUtil)
.class public Lcn/leancloud/utils/FileUtil;
.super Ljava/lang/Object;
.source "FileUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/leancloud/utils/FileUtil$MimeTypeDetector;
    }
.end annotation


# static fields
.field public static final DEFAULT_FILE_KEY_LEN:I = 0x28

.field public static final DEFAULT_MIME_TYPE:Ljava/lang/String; = "application/octet-stream"

.field private static detector:Lcn/leancloud/utils/FileUtil$MimeTypeDetector;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 16
    new-instance v0, Lcn/leancloud/utils/DefaultMimeTypeDetector;

    invoke-direct {v0}, Lcn/leancloud/utils/DefaultMimeTypeDetector;-><init>()V

    sput-object v0, Lcn/leancloud/utils/FileUtil;->detector:Lcn/leancloud/utils/FileUtil$MimeTypeDetector;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static config(Lcn/leancloud/utils/FileUtil$MimeTypeDetector;)V
    .registers 1

    .line 18
    sput-object p0, Lcn/leancloud/utils/FileUtil;->detector:Lcn/leancloud/utils/FileUtil$MimeTypeDetector;

    return-void
.end method

.method public static getExtensionFromFilename(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 22
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1d

    const-string v0, "[a-zA-Z_0-9\\.\\-\\(\\)\\%]+"

    invoke-static {v0, p0}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1d

    const/16 v0, 0x2e

    .line 23
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_1d

    add-int/lit8 v0, v0, 0x1

    .line 25
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1d
    const-string p0, ""

    return-object p0
.end method

.method public static getFileMimeType(Lcn/leancloud/LCFile;)Ljava/lang/String;
    .registers 3

    .line 32
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getName()Ljava/lang/String;

    move-result-object v0

    .line 33
    invoke-virtual {p0}, Lcn/leancloud/LCFile;->getUrl()Ljava/lang/String;

    move-result-object p0

    .line 35
    invoke-static {v0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_13

    .line 36
    invoke-static {v0}, Lcn/leancloud/utils/FileUtil;->getMimeTypeFromFilename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1f

    .line 37
    :cond_13
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1e

    .line 38
    invoke-static {p0}, Lcn/leancloud/utils/FileUtil;->getMimeTypeFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1f

    :cond_1e
    const/4 p0, 0x0

    .line 40
    :goto_1f
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    const-string p0, "application/octet-stream"

    :cond_27
    return-object p0
.end method

.method public static getMimeTypeFromFilename(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 47
    invoke-static {p0}, Lcn/leancloud/utils/FileUtil;->getExtensionFromFilename(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 48
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_15

    .line 49
    sget-object v0, Lcn/leancloud/utils/FileUtil;->detector:Lcn/leancloud/utils/FileUtil$MimeTypeDetector;

    invoke-interface {v0, p0}, Lcn/leancloud/utils/FileUtil$MimeTypeDetector;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_15

    move-object v1, p0

    :cond_15
    return-object v1
.end method

.method public static getMimeTypeFromPath(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 56
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_11

    .line 57
    sget-object v0, Lcn/leancloud/utils/FileUtil;->detector:Lcn/leancloud/utils/FileUtil$MimeTypeDetector;

    invoke-interface {v0, p0}, Lcn/leancloud/utils/FileUtil$MimeTypeDetector;->getMimeTypeFromPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_11

    move-object v1, p0

    :cond_11
    return-object v1
.end method

.method public static getMimeTypeFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 64
    invoke-static {p0}, Lcn/leancloud/utils/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_11

    .line 65
    sget-object v0, Lcn/leancloud/utils/FileUtil;->detector:Lcn/leancloud/utils/FileUtil$MimeTypeDetector;

    invoke-interface {v0, p0}, Lcn/leancloud/utils/FileUtil$MimeTypeDetector;->getMimeTypeFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_11

    move-object v1, p0

    :cond_11
    return-object v1
.end method

###### Class cn.leancloud.utils.FileUtil.MimeTypeDetector (cn.leancloud.utils.FileUtil$MimeTypeDetector)
.class public interface abstract Lcn/leancloud/utils/FileUtil$MimeTypeDetector;
.super Ljava/lang/Object;
.source "FileUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/leancloud/utils/FileUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "MimeTypeDetector"
.end annotation


# virtual methods
.method public abstract getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getMimeTypeFromPath(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getMimeTypeFromUrl(Ljava/lang/String;)Ljava/lang/String;
.end method
