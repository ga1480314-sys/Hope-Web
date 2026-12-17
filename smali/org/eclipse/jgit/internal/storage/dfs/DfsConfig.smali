###### Class org.eclipse.jgit.internal.storage.dfs.DfsConfig (org.eclipse.jgit.internal.storage.dfs.DfsConfig)
.class public final Lorg/eclipse/jgit/internal/storage/dfs/DfsConfig;
.super Lorg/eclipse/jgit/lib/StoredConfig;
.source "DfsConfig.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/StoredConfig;-><init>()V

    return-void
.end method


# virtual methods
.method public load()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation

    .line 28
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsConfig;->clear()V

    return-void
.end method

.method public save()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method
