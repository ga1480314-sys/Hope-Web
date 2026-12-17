###### Class org.eclipse.jgit.internal.storage.file.GlobalAttributesNode (org.eclipse.jgit.internal.storage.file.GlobalAttributesNode)
.class public Lorg/eclipse/jgit/internal/storage/file/GlobalAttributesNode;
.super Lorg/eclipse/jgit/attributes/AttributesNode;
.source "GlobalAttributesNode.java"


# instance fields
.field final repository:Lorg/eclipse/jgit/lib/Repository;


# direct methods
.method public constructor <init>(Lorg/eclipse/jgit/lib/Repository;)V
    .registers 2

    .line 33
    invoke-direct {p0}, Lorg/eclipse/jgit/attributes/AttributesNode;-><init>()V

    .line 34
    iput-object p1, p0, Lorg/eclipse/jgit/internal/storage/file/GlobalAttributesNode;->repository:Lorg/eclipse/jgit/lib/Repository;

    return-void
.end method


# virtual methods
.method public load()Lorg/eclipse/jgit/attributes/AttributesNode;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    new-instance v0, Lorg/eclipse/jgit/attributes/AttributesNode;

    invoke-direct {v0}, Lorg/eclipse/jgit/attributes/AttributesNode;-><init>()V

    .line 46
    iget-object v1, p0, Lorg/eclipse/jgit/internal/storage/file/GlobalAttributesNode;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v1}, Lorg/eclipse/jgit/lib/Repository;->getFS()Lorg/eclipse/jgit/util/FS;

    move-result-object v1

    .line 47
    iget-object v2, p0, Lorg/eclipse/jgit/internal/storage/file/GlobalAttributesNode;->repository:Lorg/eclipse/jgit/lib/Repository;

    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/Repository;->getConfig()Lorg/eclipse/jgit/lib/StoredConfig;

    move-result-object v2

    sget-object v3, Lorg/eclipse/jgit/lib/CoreConfig;->KEY:Lorg/eclipse/jgit/lib/Config$SectionParser;

    invoke-virtual {v2, v3}, Lorg/eclipse/jgit/lib/StoredConfig;->get(Lorg/eclipse/jgit/lib/Config$SectionParser;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/eclipse/jgit/lib/CoreConfig;

    .line 48
    invoke-virtual {v2}, Lorg/eclipse/jgit/lib/CoreConfig;->getAttributesFile()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3d

    const-string v4, "~/"

    .line 51
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_36

    .line 52
    invoke-virtual {v1}, Lorg/eclipse/jgit/util/FS;->userHome()Ljava/io/File;

    move-result-object v4

    const/4 v5, 0x2

    .line 53
    invoke-virtual {v2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 52
    invoke-virtual {v1, v4, v2}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    goto :goto_3a

    .line 55
    :cond_36
    invoke-virtual {v1, v3, v2}, Lorg/eclipse/jgit/util/FS;->resolve(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 57
    :goto_3a
    invoke-static {v0, v1}, Lorg/eclipse/jgit/internal/storage/file/FileRepository$AttributesNodeProviderImpl;->loadRulesFromFile(Lorg/eclipse/jgit/attributes/AttributesNode;Ljava/io/File;)V

    .line 59
    :cond_3d
    invoke-virtual {v0}, Lorg/eclipse/jgit/attributes/AttributesNode;->getRules()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_48

    move-object v0, v3

    :cond_48
    return-object v0
.end method
