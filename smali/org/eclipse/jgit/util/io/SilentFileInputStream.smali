###### Class org.eclipse.jgit.util.io.SilentFileInputStream (org.eclipse.jgit.util.io.SilentFileInputStream)
.class public Lorg/eclipse/jgit/util/io/SilentFileInputStream;
.super Ljava/io/FileInputStream;
.source "SilentFileInputStream.java"


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 31
    invoke-direct {p0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    .line 37
    :try_start_0
    invoke-super {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method
