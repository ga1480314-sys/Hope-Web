###### Class com.android.apksig.internal.apk.NoApkSupportedSignaturesException (com.android.apksig.internal.apk.NoApkSupportedSignaturesException)
.class public Lcom/android/apksig/internal/apk/NoApkSupportedSignaturesException;
.super Ljava/lang/Exception;
.source "NoApkSupportedSignaturesException.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "message"
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    return-void
.end method
