###### Class org.eclipse.jgit.internal.storage.dfs.DfsRepository (org.eclipse.jgit.internal.storage.dfs.DfsRepository)
.class public abstract Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;
.super Lorg/eclipse/jgit/lib/Repository;
.source "DfsRepository.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider;
    }
.end annotation


# instance fields
.field private final config:Lorg/eclipse/jgit/internal/storage/dfs/DfsConfig;

.field private final description:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;


# direct methods
.method protected constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;)V
    .registers 3

    .line 43
    invoke-direct {p0, p1}, Lorg/eclipse/jgit/lib/Repository;-><init>(Lorg/eclipse/jgit/lib/BaseRepositoryBuilder;)V

    .line 44
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsConfig;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsConfig;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->config:Lorg/eclipse/jgit/internal/storage/dfs/DfsConfig;

    .line 45
    invoke-virtual {p1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryBuilder;->getRepositoryDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    move-result-object p1

    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->description:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    return-void
.end method


# virtual methods
.method public create(Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->exists()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_22

    const-string p1, "HEAD"

    .line 83
    invoke-virtual {p0, p1, v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->updateRef(Ljava/lang/String;Z)Lorg/eclipse/jgit/lib/RefUpdate;

    move-result-object p1

    const-string v0, "refs/heads/master"

    invoke-virtual {p1, v0}, Lorg/eclipse/jgit/lib/RefUpdate;->link(Ljava/lang/String;)Lorg/eclipse/jgit/lib/RefUpdate$Result;

    move-result-object p1

    .line 84
    sget-object v0, Lorg/eclipse/jgit/lib/RefUpdate$Result;->NEW:Lorg/eclipse/jgit/lib/RefUpdate$Result;

    if-ne p1, v0, :cond_18

    return-void

    .line 85
    :cond_18
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {p1}, Lorg/eclipse/jgit/lib/RefUpdate$Result;->name()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 79
    :cond_22
    new-instance p1, Ljava/io/IOException;

    .line 80
    invoke-static {}, Lorg/eclipse/jgit/internal/JGitText;->get()Lorg/eclipse/jgit/internal/JGitText;

    move-result-object v1

    iget-object v1, v1, Lorg/eclipse/jgit/internal/JGitText;->repositoryAlreadyExists:Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, ""

    aput-object v3, v0, v2

    .line 79
    invoke-static {v1, v0}, Ljava/text/MessageFormat;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public createAttributesNodeProvider()Lorg/eclipse/jgit/attributes/AttributesNodeProvider;
    .registers 3

    .line 125
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider;-><init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider;)V

    return-object v0
.end method

.method public exists()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    instance-of v0, v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;

    if-eqz v0, :cond_13

    .line 70
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    check-cast v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRefDatabase;->exists()Z

    move-result v0

    return v0

    :cond_13
    const/4 v0, 0x1

    return v0
.end method

.method public getConfig()Lorg/eclipse/jgit/lib/StoredConfig;
    .registers 2

    .line 91
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->config:Lorg/eclipse/jgit/internal/storage/dfs/DfsConfig;

    return-object v0
.end method

.method public getDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;
    .registers 2

    .line 58
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->description:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    return-object v0
.end method

.method public getIdentifier()Ljava/lang/String;
    .registers 2

    .line 97
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getDescription()Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepositoryDescription;->getRepositoryName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public abstract getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;
.end method

.method public bridge synthetic getObjectDatabase()Lorg/eclipse/jgit/lib/ObjectDatabase;
    .registers 2

    .line 1
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    move-result-object v0

    return-object v0
.end method

.method public getReflogReader(Ljava/lang/String;)Lorg/eclipse/jgit/lib/ReflogReader;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public notifyIndexChanged(Z)V
    .registers 2

    return-void
.end method

.method public scanForRepoChanges()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getRefDatabase()Lorg/eclipse/jgit/lib/RefDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/lib/RefDatabase;->refresh()V

    .line 104
    invoke-virtual {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;->getObjectDatabase()Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;

    move-result-object v0

    invoke-virtual {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsObjDatabase;->clearCache()V

    return-void
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsRepository.EmptyAttributesNodeProvider (org.eclipse.jgit.internal.storage.dfs.DfsRepository$EmptyAttributesNodeProvider)
.class Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider;
.super Ljava/lang/Object;
.source "DfsRepository.java"

# interfaces
.implements Lorg/eclipse/jgit/attributes/AttributesNodeProvider;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EmptyAttributesNodeProvider"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider$EmptyAttributesNode;
    }
.end annotation


# instance fields
.field private emptyAttributesNode:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider$EmptyAttributesNode;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 130
    new-instance v0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider$EmptyAttributesNode;

    invoke-direct {v0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider$EmptyAttributesNode;-><init>()V

    iput-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider;->emptyAttributesNode:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider$EmptyAttributesNode;

    return-void
.end method

.method synthetic constructor <init>(Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider;)V
    .registers 2

    .line 128
    invoke-direct {p0}, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getGlobalAttributesNode()Lorg/eclipse/jgit/attributes/AttributesNode;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider;->emptyAttributesNode:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider$EmptyAttributesNode;

    return-object v0
.end method

.method public getInfoAttributesNode()Lorg/eclipse/jgit/attributes/AttributesNode;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    iget-object v0, p0, Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider;->emptyAttributesNode:Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider$EmptyAttributesNode;

    return-object v0
.end method

###### Class org.eclipse.jgit.internal.storage.dfs.DfsRepository.EmptyAttributesNodeProvider.EmptyAttributesNode (org.eclipse.jgit.internal.storage.dfs.DfsRepository$EmptyAttributesNodeProvider$EmptyAttributesNode)
.class Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider$EmptyAttributesNode;
.super Lorg/eclipse/jgit/attributes/AttributesNode;
.source "DfsRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/eclipse/jgit/internal/storage/dfs/DfsRepository$EmptyAttributesNodeProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EmptyAttributesNode"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 145
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/eclipse/jgit/attributes/AttributesNode;-><init>(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public parse(Ljava/io/InputStream;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method
