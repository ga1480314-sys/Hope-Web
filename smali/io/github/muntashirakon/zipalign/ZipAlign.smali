###### Class io.github.muntashirakon.zipalign.ZipAlign (io.github.muntashirakon.zipalign.ZipAlign)
.class public Lio/github/muntashirakon/zipalign/ZipAlign;
.super Ljava/lang/Object;
.source "ZipAlign.java"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string/jumbo v0, "zipalign"

    .line 5
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native doZipAlign(Ljava/lang/String;Ljava/lang/String;IZ)Z
.end method

.method public static native isZipAligned(Ljava/lang/String;I)Z
.end method
