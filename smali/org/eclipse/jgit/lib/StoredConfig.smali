###### Class org.eclipse.jgit.lib.StoredConfig (org.eclipse.jgit.lib.StoredConfig)
.class public abstract Lorg/eclipse/jgit/lib/StoredConfig;
.super Lorg/eclipse/jgit/lib/Config;
.source "StoredConfig.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Lorg/eclipse/jgit/lib/Config;-><init>()V

    return-void
.end method

.method public constructor <init>(Lorg/eclipse/jgit/lib/Config;)V
    .registers 2

    .line 36
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/Config;-><init>(Lorg/eclipse/jgit/lib/Config;)V

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 1

    .line 63
    invoke-super {p0}, Lorg/eclipse/jgit/lib/Config;->clear()V

    return-void
.end method

.method public abstract load()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/eclipse/jgit/errors/ConfigInvalidException;
        }
    .end annotation
.end method

.method public abstract save()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
