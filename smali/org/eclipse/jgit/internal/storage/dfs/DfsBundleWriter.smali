###### Class org.eclipse.jgit.internal.storage.dfs.DfsBundleWriter (org.eclipse.jgit.internal.storage.dfs.DfsBundleWriter)
.class public Lorg/eclipse/jgit/internal/storage/dfs/DfsBundleWriter;
.super Ljava/lang/Object;
.source "DfsBundleWriter.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static writeEntireRepositoryAsBundle(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    new-instance v0, Lorg/eclipse/jgit/transport/BundleWriter;

    invoke-direct {v0, p2}, Lorg/eclipse/jgit/transport/BundleWriter;-><init>(Lorg/eclipse/jgit/lib/Repository;)V

    .line 41
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v1

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/RefDatabase;->getRefs()Ljava/util/List;

    move-result-object v1

    new-instance v2, Lorg/eclipse/jgit/internal/storage/dfs/DfsBundleWriter$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsBundleWriter$$ExternalSyntheticLambda0;-><init>(Lorg/eclipse/jgit/transport/BundleWriter;)V

    invoke-interface {v1, v2}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 42
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 43
    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    move-result-object p2

    invoke-virtual {p2}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->getPacks()[Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;

    move-result-object p2

    array-length v2, p2

    const/4 v3, 0x0

    :goto_24
    if-lt v3, v2, :cond_2d

    .line 46
    invoke-virtual {v0, v1}, Lorg/eclipse/jgit/transport/BundleWriter;->addObjectsAsIs(Ljava/util/Collection;)V

    .line 47
    invoke-virtual {v0, p0, p1}, Lorg/eclipse/jgit/transport/BundleWriter;->writeBundle(Lorg/eclipse/jgit/lib/ProgressMonitor;Ljava/io/OutputStream;)V

    return-void

    .line 43
    :cond_2d
    aget-object v4, p2, v3

    .line 44
    new-instance v5, Lorg/eclipse/jgit/internal/storage/dfs/DfsCachedPack;

    invoke-direct {v5, v4}, Lorg/eclipse/jgit/internal/storage/dfs/DfsCachedPack;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsPackFile;)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_24
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsBundleWriter$$ExternalSyntheticLambda0 (org.eclipse.jgit.internal.storage.dfs.DfsBundleWriter$$ExternalSyntheticLambda0)
.class public final synthetic Lorg/eclipse/jgit/internal/storage/dfs/DfsBundleWriter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lorg/eclipse/jgit/transport/BundleWriter;


# direct methods
.method public synthetic constructor <init>(Lorg/eclipse/jgit/transport/BundleWriter;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBundleWriter$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/transport/BundleWriter;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsBundleWriter$$ExternalSyntheticLambda0;->f$0:Lorg/eclipse/jgit/transport/BundleWriter;

    check-cast p1, Lorg/eclipse/jgit/lib/Ref;

    invoke-virtual {v0, p1}, Lorg/eclipse/jgit/transport/BundleWriter;->include(Lorg/eclipse/jgit/lib/Ref;)V

    return-void
.end method
